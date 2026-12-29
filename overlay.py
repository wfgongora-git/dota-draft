#!/usr/bin/env python3
"""Overlay para Dota 2 en Windows: una franja pequeña encima del juego.

Muestra lo que dice tu servidor: en el draft, tu probabilidad y las sugerencias que calcula la página;
en partida, el reloj, tu recompra y tu próximo item. No mira la pantalla ni toca el juego: solo dibuja
una ventana que deja pasar los clics. Dota debe estar en ventana sin bordes.

  Ctrl+Alt+O  ocultar o mostrar
  Ctrl+Alt+P  mover: arrastra, usa la rueda para el tamaño, y otra vez Ctrl+Alt+P para fijarlo

Los retratos e iconos se descargan una vez de los servidores de Steam y quedan guardados. Si falta OpenCV
(lo instala iniciar-lector.bat), sale solo el texto.
"""
import argparse, json, math, os, re, sys, threading, time, urllib.request

try:
    import cv2
    import numpy as np
except ImportError:
    cv2 = None
try:
    import mss
except ImportError:
    mss = None

VERSION = 9
WIN = sys.platform == "win32"
APPDIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "DotaDraft")
CFG = os.path.join(APPDIR, "overlay.json")
CDN = "https://cdn.cloudflare.steamstatic.com/apps/dota2/images/dota_react/"
E = "DOTA_GAMERULES_STATE_"
DRAFT, LIVE = (E + "HERO_SELECTION", E + "STRATEGY_TIME"), E + "GAME_IN_PROGRESS"
BG, LINE, INK, MUT, WARN, OK = "#131B27", "#2A3545", "#E7EDF6", "#98A6B9", "#F1C66B", "#55D6A5"  # los de la página
TEXTO, NUMERO = "Bahnschrift SemiCondensed", "Georgia"
# id, nombre, primera vez, cada cuánto, última (segundos). Los mismos tiempos que AV en web/index.html
AVISOS = [("agua", "Runas de agua", 120, 120, 240), ("poder", "Runa de poder", 360, 120, 36000),
          ("oro", "Runas de oro", 240, 240, 36000), ("sab", "Sabiduría", 420, 420, 36000),
          ("stack", "Stack", 115, 60, 895), ("torm", "Tormentor", 900, 900, 900), ("loto", "Lotos", 180, 180, 1080)]
NORMAL = ["agua", "poder", "oro", "sab", "stack", "torm"]  # encendidos si la página no dice otra cosa

RUNAS = ("agua", "poder", "oro", "sab")  # estas salen siempre, aunque les quites la voz


def mmss(t):
    return f"{int(t) // 60}:{int(t) % 60:02d}"


def miles(n):
    return f"{n:,}".replace(",", ".")


def reloj(s, passed):
    """Segundos de partida ahora; sigue corriendo entre dos datos de Dota, salvo en pausa."""
    c = s.get("clock")
    if c is not None and not s.get("paused") and s.get("hora") is not None:
        return s["hora"] + min(15, passed)
    return None if c is None else c + (0 if s.get("paused") else min(15, (s.get("age") or 0) + passed))


def lineas(s, passed=0):
    """Qué mostrar: lista de (texto, valor, color, icono). Valor None es un título. Vacía = no se ve nada."""
    if not s.get("connected"):
        return []
    gs, v = s.get("game_state"), s.get("vista") or {}
    if v.get("age", 0) + passed > 30:
        v = {}  # la página se cerró: mejor nada que algo viejo
    callada = [("Sin voz: toca la página", None, WARN, "")] if v.get("voz") == "toca" else []
    if gs in DRAFT:
        if not v:
            return [("Abre la página del draft", None, MUT, "")]
        out = [("Descarga el overlay nuevo", None, WARN, "")] if (s.get("overlay_v") or 0) > VERSION else []
        out += callada
        if v.get("pct"):
            out.append(("Prob. de ganar", f"{v['pct']}%", OK if v["pct"] >= 50 else WARN, ""))
        if v.get("rows"):
            out.append((v.get("title") or "", None, MUT, ""))
            icos = v.get("icos") or []
            out += [(r[0], r[1], OK if r[1].startswith("+") else INK, icos[i] if i < len(icos) else "") for i, r in enumerate(v["rows"])]
        return out
    c = reloj(s, passed)
    if gs != LIVE or c is None:
        return []
    on = v["avisos"] if "avisos" in v else NORMAL
    # recién subiste de nivel: qué habilidad subir. La página la quita sola a los pocos segundos
    sube = [(v["sube"], f"Nivel {v['nivel']}", WARN, v.get("sube_ico") or "talento")] if v.get("sube") and v.get("nivel") else []
    c, nxt = math.floor(c), []  # como el reloj del juego: si marca 1:40, para las 2:00 faltan 20
    for k, name, first, every, last in AVISOS:
        t = next((t for t in range(first, last + 1, every) if t >= c), None)
        if t is not None and (k in on or k in RUNAS) and (k != "stack" or t - c <= 20):  # el stack es cada minuto: solo cuando ya toca
            nxt.append((t - c, name, k))
    out = callada + sube + [(n, mmss(d), WARN if d <= 30 else INK, k) for d, n, k in sorted(nxt)]
    if s.get("ulti"):
        name, cd = s["ulti"]
        cd = math.ceil(max(0, cd - (0 if s.get("paused") else (s.get("age") or 0) + passed)))
        out.append(("Tu ulti", mmss(cd) if cd else "Lista", MUT if cd else OK, "abilities/" + name))
    corre = 0 if s.get("paused") else (s.get("age") or 0) + passed
    puestas = [(k, cd - corre) for k, cd in s.get("recargas") or [] if k in (v.get("recarga") or []) and cd > corre]
    out += [(k.replace("_", " ").title(), mmss(math.ceil(cd)), MUT, "items/" + k) for k, cd in sorted(puestas, key=lambda x: x[1])[:2]]
    if s.get("tp") == 0 and s.get("vivo", True) and c >= 120 and "tp" in on:
        out.append(("TP", "No llevas", WARN, "items/tpscroll"))
    if s.get("wards") is not None and "wards" in on:
        w = math.ceil(max(0, s["wards"] - corre))
        out.append(("Wards", mmss(w) if w else "Hay", MUT if w else OK, "items/ward_observer"))
    cost, gold, cd = s.get("buyback"), s.get("gold"), s.get("buyback_cd") or 0
    if c >= 1200 and cost and gold is not None:
        out.append(("Recompra", mmss(cd), MUT, "rec") if cd > 0 else ("Recompra", "Lista", OK, "rec") if gold >= cost
                   else ("Recompra", f"Faltan {miles(cost - gold)}", WARN, "rec"))
    if v.get("item"):
        name, left = v["item"][:2]
        out.append((name, f"Faltan {miles(left)}" if left else "Te alcanza", INK if left else OK, v.get("item_ico") or ""))
    return out


class Datos(threading.Thread):
    """Pregunta el estado al servidor sin frenar la ventana."""
    def __init__(self, server):
        super().__init__(daemon=True)
        self.url, self.s, self.t, self.off = server.rstrip("/") + "/gsi/state?overlay=1", {}, 0, False
        self.open = urllib.request.build_opener(urllib.request.ProxyHandler({})).open

    def run(self):
        while True:
            try:
                with self.open(self.url, timeout=4) as r:
                    self.s, self.t = json.load(r), time.monotonic()
                if self.off:
                    print("Overlay: conectado otra vez.", flush=True)
                self.off = False
            except Exception as e:
                if not self.off:
                    print("Overlay: sin conexión con el servidor:", e, flush=True)
                self.off = True
            time.sleep(1 if self.s.get("game_state") in (*DRAFT, LIVE) else 3)

    def vivo(self):
        return bool(self.t) and time.monotonic() - self.t < 20

    def lineas(self):
        passed = time.monotonic() - self.t
        return lineas(self.s, passed) if self.t and passed < 20 else []


def dibujo(k):
    """Símbolo propio de cada aviso, 128 x 128 con transparencia. None si no hay."""
    m = np.zeros((128, 128, 4), np.uint8)
    col = lambda h: (int(h[4:], 16), int(h[2:4], 16), int(h[:2], 16), 255)
    pol = lambda p, h: cv2.fillPoly(m, [np.array(p, np.int32)], col(h))
    cir = lambda x, y, r, h, g=-1: cv2.circle(m, (x, y), r, col(h), g)
    if k == "agua":
        pol([(64, 8), (96, 62), (32, 62)], "4FA9E8"); cir(64, 78, 37, "4FA9E8"); cir(51, 84, 11, "BFE4FF")
    elif k == "poder":
        pol([(64, 6), (110, 42), (96, 112), (32, 112), (18, 42)], "D9573F"); pol([(64, 26), (90, 62), (64, 98), (38, 62)], "FFD9A0")
    elif k == "oro":
        cir(64, 64, 54, "E9A92E"); cir(64, 64, 40, "FFE08A"); pol([(64, 38), (84, 64), (64, 90), (44, 64)], "B87514")
    elif k == "sab":
        pol([(64, 4), (80, 48), (124, 64), (80, 80), (64, 124), (48, 80), (4, 64), (48, 48)], "A98BF0"); cir(64, 64, 13, "F1EAFF")
    elif k == "stack":
        for y, h in ((92, "3E8F62"), (64, "5DB985"), (36, "A5E8BF")):
            pol([(64, y - 26), (116, y), (64, y + 26), (12, y)], h)
    elif k == "torm":
        pol([(64, 8), (112, 34), (64, 60), (16, 34)], "BDF3F0"); pol([(16, 34), (64, 60), (64, 120), (16, 92)], "2F9AA0")
        pol([(112, 34), (64, 60), (64, 120), (112, 92)], "58C7C9")
    elif k == "loto":
        for a, h in ((-68, "D9659A"), (68, "D9659A"), (-35, "EE8DB6"), (35, "EE8DB6"), (0, "FFC4DA")):
            t = np.deg2rad(a); cv2.ellipse(m, ((float(64 + 42 * np.sin(t)), float(104 - 42 * np.cos(t))), (34.0, 84.0), float(a)), col(h), -1)
    elif k == "rec":
        cv2.ellipse(m, (64, 66), (42, 42), 0, -50, 215, col("7ED6A2"), 17); pol([(64, 2), (110, 26), (68, 62)], "7ED6A2")
    elif k == "talento":
        for a, b in (((64, 122), (64, 14)), ((64, 98), (24, 66)), ((64, 98), (104, 66)), ((64, 64), (34, 34)), ((64, 64), (94, 34))):
            cv2.line(m, a, b, col("E9C46A"), 12)
    else:
        return None
    return m


class Iconos(threading.Thread):
    """Retratos e iconos: los pide a Steam una sola vez, los guarda en el disco y no frena la ventana."""
    def __init__(self, carpeta=None, bajar=None):
        super().__init__(daemon=True)
        self.dir, self.bajar = carpeta or os.path.join(APPDIR, "img"), bajar or self.steam
        self.im, self.falta, self.luego, self.hay = {}, [], {}, threading.Event()

    @staticmethod
    def steam(k):
        with urllib.request.urlopen(urllib.request.Request(CDN + k + ".png", headers={"User-Agent": "dota-draft-overlay"}), timeout=10) as r:
            return r.read(3_000_000)

    def get(self, k):
        """La imagen, o None si no existe o todavía no llega."""
        if k not in self.im:
            if "/" not in k:
                self.im[k] = dibujo(k)
            elif not re.fullmatch(r"(heroes|items|abilities)/[a-z0-9_]{1,80}", k):
                self.im[k] = None
            elif k not in self.falta and time.monotonic() >= self.luego.get(k, 0):
                self.falta.append(k)
                self.hay.set()
        return self.im.get(k)

    def traer(self, k):
        ruta, leer = os.path.join(self.dir, k.replace("/", "_") + ".png"), lambda b: cv2.imdecode(np.frombuffer(b, np.uint8), cv2.IMREAD_UNCHANGED) if b else None
        m = None
        if os.path.exists(ruta):
            with open(ruta, "rb") as f:
                m = leer(f.read())
        if m is None:
            b = self.bajar(k)
            m = leer(b)
            if m is None:
                raise ValueError("no es una imagen")
            try:
                os.makedirs(self.dir, exist_ok=True)
                with open(ruta, "wb") as f:
                    f.write(b)
            except OSError:
                pass  # sin copia en disco: se vuelve a pedir la próxima vez
        if m.dtype == np.uint16:
            m = (m >> 8).astype(np.uint8)
        if m.ndim == 2:
            m = cv2.cvtColor(m, cv2.COLOR_GRAY2BGR)
        return m if m.shape[2] == 4 else cv2.cvtColor(m, cv2.COLOR_BGR2BGRA)

    def run(self):
        while True:
            self.hay.wait()
            self.hay.clear()
            while self.falta:
                k = self.falta[0]
                try:
                    self.im[k] = self.traer(k)
                except Exception:
                    self.luego[k] = time.monotonic() + 60  # sin internet: se intenta otra vez en un minuto
                self.falta.pop(0)

    @staticmethod
    def celda(m, w, h):
        """La imagen en una casilla de w x h sobre el fondo, en PNG. Lo cuadrado va entero; lo ancho llena la casilla."""
        ih, iw = m.shape[:2]
        k = min(w, h - 2) / max(iw, ih) if iw <= ih * 1.1 else max(w / iw, h / ih)
        W, H = max(1, round(iw * k)), max(1, round(ih * k))
        a = m[:, :, 3:].astype(np.float32) / 255
        m = np.dstack([m[:, :, :3] * a, a * 255]).astype(np.float32)  # sin bordes oscuros al reducir
        m = cv2.resize(m, (W, H), interpolation=cv2.INTER_AREA if k < 1 else cv2.INTER_LINEAR)
        x, y = max(0, (W - w) // 2), max(0, (H - h) // 2)
        m = m[y:y + h, x:x + w]
        out = np.empty((h, w, 3), np.float32)
        out[:] = [int(BG[i:i + 2], 16) for i in (5, 3, 1)]
        y, x = (h - m.shape[0]) // 2, (w - m.shape[1]) // 2
        s = out[y:y + m.shape[0], x:x + m.shape[1]]
        s[:] = s * (1 - m[:, :, 3:] / 255) + m[:, :, :3]
        return cv2.imencode(".png", np.clip(out + .5, 0, 255).astype(np.uint8))[1].tobytes()


def objetivo(s):
    """Qué señalar en la barra de poderes: (icono a buscar, si es el árbol de talentos). None si no hay punto por gastar."""
    v = s.get("vista") or {}
    if not s.get("connected") or s.get("game_state") != LIVE or not v.get("sube"):
        return None
    if v.get("sube_ico"):
        return v["sube_ico"], False
    return ("abilities/" + s["primera"], True) if v["sube"].lower() == "un talento" and s.get("primera") else None


def ubicar(barra, icono, k):
    """(x, y, lado) del poder dentro de la imagen de la barra, o None si no está claro.
    El tamaño cambia con la cantidad de poderes del héroe. Compara solo la franja del centro: arriba va la tecla y abajo el maná. En gris, porque así salen los no aprendidos."""
    g, t = cv2.cvtColor(barra, cv2.COLOR_BGR2GRAY), cv2.cvtColor(icono[:, :, :3], cv2.COLOR_BGR2GRAY)
    mejor = (0, None)
    for lado in sorted({round(n * k) for n in range(44, 79, 2)}):
        x0, x1, y0, y1 = (round(lado * f) for f in (.06, .94, .28, .74))
        p = cv2.resize(t, (lado, lado), interpolation=cv2.INTER_AREA)[y0:y1, x0:x1]
        if p.shape[0] < 8 or p.shape[0] > g.shape[0] or p.shape[1] > g.shape[1] or p.std() < 4:
            continue
        _, v, _, (x, y) = cv2.minMaxLoc(cv2.matchTemplate(g, p, cv2.TM_CCOEFF_NORMED))
        if v > mejor[0]:
            mejor = (v, (x - x0, y - y0, lado))
    return mejor[1] if mejor[0] >= .89 else None  # el correcto da .92 o más; el que más se parece de otros héroes, .87


class Flecha:
    """Marco y flecha sobre el poder que toca subir. Mira solo la barra de poderes, y solo con un punto sin gastar."""
    NADA = "#010203"  # color que Windows deja transparente

    def __init__(self, raiz, win, iconos):
        import tkinter as tk
        self.win, self.ic, self.sct = win, iconos, None
        self.que, self.pos, self.luego, self.fallos, self.puesta, self.geo = None, None, 0, 0, False, None
        self.t = t = tk.Toplevel(raiz)
        t.title("Flecha Draft Dota 2")
        t.overrideredirect(True)
        t.attributes("-topmost", True)
        t.attributes("-transparentcolor", self.NADA)
        self.cv = tk.Canvas(t, bg=self.NADA, highlightthickness=0)
        self.cv.pack(fill="both", expand=True)
        t.update_idletasks()
        win.show(t.winfo_id(), False)

    def busca(self, que, rect):
        x, y, w, h = rect
        k, m = h / 1080, self.ic.get(que[0])
        if m is None:
            return None
        self.sct = self.sct or getattr(mss, "MSS", mss.mss)()
        caja = {"left": x + round(w / 2 - 480 * k), "top": y + h - round(180 * k), "width": round(960 * k), "height": round(130 * k)}
        p = ubicar(np.ascontiguousarray(np.asarray(self.sct.grab(caja))[:, :, :3]), m, k)
        if not p:
            return None
        px, py, lado = caja["left"] + p[0], caja["top"] + p[1], p[2]
        return (px - round(112 * k), py + lado // 2 - round(27 * k), round(58 * k), True) if que[1] else (px, py, lado, False)

    def paso(self, s, rect):
        """rect es la ventana de Dota si está al frente, o None."""
        que, ya = objetivo(s) if rect else None, time.monotonic()
        if (que, rect) != self.que:
            self.que, self.pos, self.luego, self.fallos = (que, rect), None, 0, 0
        if que and ya >= self.luego:
            self.luego, p = ya + 1.5, self.busca(que, rect)
            self.fallos = 0 if p else self.fallos + 1
            if p or self.fallos >= 2:  # miraste otra unidad o algo tapa la barra
                self.pos = p
        ver = bool(que and self.pos)
        if ver != self.puesta:
            self.puesta, self.geo = ver, None
            self.win.show(self.t.winfo_id(), ver)
            self.t.update_idletasks()
        if ver:
            self.dibuja(rect[3] / 1080, int(ya * 2) % 2)
            self.win.style(self.t.winfo_id(), True)
            self.win.place(self.t.winfo_id(), *self.sitio)

    def dibuja(self, k, sube):
        x, y, lado, arbol = self.pos
        m, arriba = max(3, round(5 * k)), round(58 * k)  # sobre el poder queda libre el botón "+" de Dota
        W, H = lado + 2 * m, lado + m + arriba
        geo, self.sitio = f"{W}x{H}+{x - m}+{y - arriba}", (x - m, y - arriba)
        if (geo, sube) == self.geo:
            return
        if not self.geo or self.geo[0] != geo:
            self.t.geometry(geo)
        self.geo = (geo, sube)
        c, g = self.cv, max(2, round(3 * k))
        c.delete("all")
        (c.create_oval if arbol else c.create_rectangle)(g // 2 + 1, arriba - m + g // 2 + 1, W - g // 2 - 1, H - g // 2 - 1, outline=WARN, width=g)
        cx, y0, a = W // 2, round((2 if sube else 7) * k), round(13 * k)
        c.create_polygon(cx - a // 2, y0, cx + a // 2, y0, cx + a // 2, y0 + a * 3 // 4, cx + a, y0 + a * 3 // 4, cx, y0 + a * 7 // 4,
                         cx - a, y0 + a * 3 // 4, cx - a // 2, y0 + a * 3 // 4, fill=WARN, outline=BG, width=max(1, round(k)))


class Windows:
    """Lo que tkinter no trae: dejar pasar los clics, atajos globales y saber si Dota está al frente."""
    TITLE = "Dota 2"

    def __init__(self):
        import ctypes
        from ctypes import wintypes as w
        self.c, self.w, self.u = ctypes, w, ctypes.WinDLL("user32", use_last_error=True)
        u, H = self.u, w.HWND
        for name, args, res in (("GetForegroundWindow", [], H), ("GetWindowTextW", [H, w.LPWSTR, ctypes.c_int], ctypes.c_int),
                                ("GetClientRect", [H, ctypes.POINTER(w.RECT)], w.BOOL), ("ClientToScreen", [H, ctypes.POINTER(w.POINT)], w.BOOL),
                                ("GetAncestor", [H, w.UINT], H), ("GetWindowLongW", [H, ctypes.c_int], w.LONG),
                                ("SetWindowLongW", [H, ctypes.c_int, w.LONG], w.LONG),
                                ("ShowWindow", [H, ctypes.c_int], w.BOOL),
                                ("SetWindowPos", [H, H, ctypes.c_int, ctypes.c_int, ctypes.c_int, ctypes.c_int, w.UINT], w.BOOL),
                                ("RegisterHotKey", [H, ctypes.c_int, w.UINT, w.UINT], w.BOOL),
                                ("GetMessageW", [ctypes.POINTER(w.MSG), H, w.UINT, w.UINT], w.BOOL)):
            f = getattr(u, name)
            f.argtypes, f.restype = args, res
        try:
            ctypes.windll.shcore.SetProcessDpiAwareness(2)
        except (AttributeError, OSError):
            u.SetProcessDPIAware()

    def dota(self):
        """(x, y, ancho, alto) de Dota si está al frente, o None."""
        h, buf = self.u.GetForegroundWindow(), self.c.create_unicode_buffer(64)
        self.u.GetWindowTextW(h, buf, 64)
        if buf.value != self.TITLE:
            return None
        r, p = self.w.RECT(), self.w.POINT(0, 0)
        if not self.u.GetClientRect(h, self.c.byref(r)) or r.bottom < 400 or not self.u.ClientToScreen(h, self.c.byref(p)):
            return None
        return p.x, p.y, r.right, r.bottom

    def show(self, wid, on):
        self.u.ShowWindow(self.u.GetAncestor(wid, 2), 4 if on else 0)  # 4 = mostrar sin activar

    def place(self, wid, x, y):
        """Posición exacta: la que se pide por tkinter a veces se pierde al mostrar la ventana."""
        self.u.SetWindowPos(self.u.GetAncestor(wid, 2), self.w.HWND(-1), x, y, 0, 0, 0x1 | 0x10)

    def style(self, wid, through):
        """Encima de todo, sin quitarle el foco a Dota, y transparente a los clics salvo al moverlo."""
        h = self.u.GetAncestor(wid, 2)
        old = self.u.GetWindowLongW(h, -20)
        new = (old | 0x80000 | 0x8000000 | 0x80 | 0x20) if through else (old | 0x80000 | 0x8000000 | 0x80) & ~0x20
        if new != old:
            self.u.SetWindowLongW(h, -20, new)
        self.u.SetWindowPos(h, self.w.HWND(-1), 0, 0, 0, 0, 0x1 | 0x2 | 0x10)

    def hotkeys(self, keys, call):
        def loop():
            for i, k in enumerate(keys, 1):
                if not self.u.RegisterHotKey(None, i, 0x4000 | 0x1 | 0x2, ord(k)):
                    print(f"Overlay: otro programa ya usa Ctrl+Alt+{k}.", flush=True)
            m = self.w.MSG()
            while self.u.GetMessageW(self.c.byref(m), None, 0, 0) > 0:
                if m.message == 0x312:
                    call(keys[m.wParam - 1])
        threading.Thread(target=loop, daemon=True).start()


class Overlay:
    # ancho y tamaño de letra a 1080p. En el draft va en la columna libre de la derecha: a la izquierda taparía
    # los retratos de los héroes, que además es donde lector.py ve los bans
    SIZE = {"": (270, 17), "d": (188, 14)}
    ICONO = {"": (50, 31), "d": (44, 27)}  # casilla del icono, y alto de su fila

    def __init__(self, datos, win, opacidad=.85, iconos=None):
        import tkinter as tk
        self.foto, self.fotos, self.ic = tk.PhotoImage, {}, iconos
        self.d, self.win = datos, win
        self.cfg = {"x": .015, "y": .19, "k": 1.0, "dx": .9, "dy": .17, "dk": 1.0}  # fracción de la ventana de Dota; d = draft
        try:
            with open(CFG, encoding="utf-8") as f:
                self.cfg.update({k: float(v) for k, v in json.load(f).items() if k in self.cfg})
        except (OSError, ValueError, TypeError, AttributeError):
            pass
        self.m, self.error = "", ""
        self.hidden = self.move = self.shown = False
        self.keys, self.rect, self.drawn, self.grab = [], None, None, None
        self.tk = r = tk.Tk()
        r.title("Overlay Draft Dota 2")
        r.overrideredirect(True)
        r.attributes("-topmost", True)
        r.attributes("-alpha", opacidad)
        self.cv = tk.Canvas(r, bg=BG, highlightthickness=1, highlightbackground=LINE)
        self.cv.pack(fill="both", expand=True)
        self.cv.bind("<Button-1>", lambda e: setattr(self, "grab", (e.x, e.y)))
        self.cv.bind("<B1-Motion>", self.drag)
        self.cv.bind("<MouseWheel>", lambda e: self.zoom(1 if e.delta > 0 else -1))
        r.update_idletasks()
        win.show(r.winfo_id(), False)
        self.flecha = Flecha(r, win, iconos) if iconos and mss else None
        win.hotkeys("OP", self.keys.append)

    def zoom(self, d):
        if self.move:
            self.cfg[self.m + "k"] = min(2.0, max(.6, self.cfg[self.m + "k"] + .05 * d))
            self.paso()

    def drag(self, e):
        if self.move and self.rect and self.grab:
            x, y, w, h = self.rect
            self.cfg[self.m + "x"] = (e.x_root - self.grab[0] - x) / w
            self.cfg[self.m + "y"] = (e.y_root - self.grab[1] - y) / h
            self.paso()

    def save(self):
        try:
            os.makedirs(APPDIR, exist_ok=True)
            with open(CFG, "w", encoding="utf-8") as f:
                json.dump(self.cfg, f)
        except OSError as e:
            print("Overlay: no se pudo guardar la posición:", e, flush=True)

    def tick(self):
        """Cuatro veces por segundo. Si algo falla se avisa y se sigue: nunca queda una imagen congelada."""
        try:
            self.paso()
        except Exception as e:
            if repr(e) != self.error:
                self.error = repr(e)
                print("Overlay: algo falló y lo reintento:", self.error, flush=True)
            self.drawn, self.shown = None, False
            self.win.show(self.tk.winfo_id(), False)
        self.tk.after(250, self.tick)

    def paso(self):
        while self.keys:
            if self.keys.pop(0) == "O":
                self.hidden = not self.hidden
            else:
                self.move = not self.move
                if self.move:
                    self.hidden = False
                else:
                    self.save()
        front = self.win.dota()
        if front:
            self.rect = front
        if self.flecha:
            self.flecha.paso(self.d.s, front if not self.hidden and self.d.vivo() else None)
        ls = self.d.lineas()
        self.m = "d" if self.d.s.get("game_state") in DRAFT else ""
        if self.move:
            ls = (ls or [("Runa de poder", "0:18", WARN, "poder"), ("Sabiduría", "2:18", INK, "sab"), ("Recompra", "Lista", OK, "rec")]) + \
                 [("Ctrl+Alt+P para fijar", None, MUT, "")]
        show = bool(ls) and self.rect and not self.hidden and (front or self.move)
        if bool(show) != self.shown:
            self.shown, self.drawn = bool(show), None
            self.win.show(self.tk.winfo_id(), self.shown)
            self.tk.update_idletasks()  # la posición que se pide con la ventana escondida se pierde
        if show:
            self.draw(ls)
            self.win.style(self.tk.winfo_id(), not self.move)

    @staticmethod
    def destacada(ls):
        """La fila que va en dorado: tu mejor pick, la habilidad que toca o lo que falta menos de 30 segundos."""
        return next((i for i, (_, v, col, _) in enumerate(ls) if v and (v.startswith(("+", "Nivel")) or (col == WARN and v[0].isdigit() and ":" in v))), None)

    def icono(self, k, w, h):
        if (k, w, h) not in self.fotos:
            self.fotos[k, w, h] = self.foto(master=self.tk, data=self.ic.celda(self.ic.get(k), w, h), format="png")
        return self.fotos[k, w, h]

    def draw(self, ls):
        x, y, w, h = self.rect
        k = h / 1080 * self.cfg[self.m + "k"]
        px = lambda v: max(1, round(v * k))
        wide, letra = self.SIZE[self.m]
        iw, ih = self.ICONO[self.m] if self.ic else (0, 27)
        alto = [px(24 if v is None else ih if i else 27) for _, v, _, i in ls]
        W, H = px(wide + iw - (20 if iw else 0)), px(16) + sum(alto)
        pics = [self.ic.get(i) is not None if self.ic and i else False for *_, i in ls]
        # dentro de la pantalla y debajo de la barra de héroes, que es lo que lee lector.py
        self.cfg[self.m + "x"] = min(max(self.cfg[self.m + "x"], 0), 1 - W / w)
        self.cfg[self.m + "y"] = min(max(self.cfg[self.m + "y"], .14), 1 - H / h)
        X, Y = x + round(self.cfg[self.m + "x"] * w), y + round(self.cfg[self.m + "y"] * h)
        geo = f"{W}x{H}+{X}+{Y}"
        if (geo, ls, pics) == self.drawn and (self.tk.winfo_x(), self.tk.winfo_y()) == (X, Y):
            return
        self.drawn = (geo, ls, pics)
        self.tk.geometry(geo)
        c, yy = self.cv, px(8)
        c.delete("all")
        if len(self.fotos) > 80:
            self.fotos.clear()
        c.create_rectangle(0, 0, W, px(4), fill=WARN, width=0)
        oro = self.destacada(ls)
        for n, (text, val, col, ico) in enumerate(ls):
            row, left = alto[n], px(10)
            if n == oro:
                c.create_rectangle(0, yy, W, yy + row, fill=WARN, width=0)
                col = BG
            if iw and ico:
                left = px(iw) + px(8)
                if pics[n]:
                    c.create_image(0, yy, anchor="nw", image=self.icono(ico, px(iw), row))
            mid, size = yy + row // 2, -px(13 if val is None and self.m else 14 if val is None else letra)
            right = 0
            if val is not None:
                i = c.create_text(W - px(10), mid, anchor="e", text=val, fill=col, font=(NUMERO, size, "bold"))
                right = W - c.bbox(i)[0] + px(8)
            i = c.create_text(left, mid, anchor="w", text=text, fill=col if col in (WARN, MUT, BG) else INK, font=(TEXTO, size))
            while text and c.bbox(i)[2] > W - (right or px(6)):  # nombres largos: se recortan
                text = text[:-1]
                c.itemconfigure(i, text=text.rstrip() + "…")
            yy += row


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--server", default="http://localhost:8080", help="dirección de tu servidor (el .bat ya la trae)")
    ap.add_argument("--opacidad", type=float, default=.85, help="de 0.3 a 1")
    a = ap.parse_args()
    if not WIN:
        sys.exit("El overlay es para Windows.")
    try:
        import tkinter  # noqa: F401
    except ImportError:
        sys.exit("Overlay: a tu Python le falta tkinter. Instálalo desde python.org con la opción tcl/tk. El lector sigue igual.")
    win, d = Windows(), Datos(a.server)
    d.start()
    ic = Iconos() if cv2 else None
    if ic:
        ic.start()
    else:
        print("Overlay: sin iconos porque falta OpenCV. Abre iniciar-lector.bat, que lo instala.", flush=True)
    o = Overlay(d, win, min(1, max(.3, a.opacidad)), ic)
    print("Overlay listo. Ctrl+Alt+O lo oculta o muestra; Ctrl+Alt+P permite arrastrarlo y cambiar su tamaño con la rueda.", flush=True)
    o.tick()
    o.tk.mainloop()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
