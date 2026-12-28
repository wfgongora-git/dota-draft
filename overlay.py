#!/usr/bin/env python3
"""Overlay para Dota 2 en Windows: una franja pequeña encima del juego.

Muestra lo que dice tu servidor: en el draft, tu probabilidad y las sugerencias que calcula la página;
en partida, el reloj, tu recompra y tu próximo item. No mira la pantalla ni toca el juego: solo dibuja
una ventana que deja pasar los clics. Dota debe estar en ventana sin bordes.

  Ctrl+Alt+O  ocultar o mostrar
  Ctrl+Alt+M  mover: arrastra, usa la rueda para el tamaño, y otra vez Ctrl+Alt+M para fijarlo

Lo abre iniciar-lector.bat. Solo usa la biblioteca estándar de Python.
"""
import argparse, json, os, sys, threading, time, urllib.request

WIN = sys.platform == "win32"
APPDIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "DotaDraft")
CFG = os.path.join(APPDIR, "overlay.json")
E = "DOTA_GAMERULES_STATE_"
DRAFT, LIVE = (E + "HERO_SELECTION", E + "STRATEGY_TIME"), E + "GAME_IN_PROGRESS"
BG, LINE, INK, MUT, WARN, OK = "#10262A", "#2F484D", "#F6EEDC", "#BFCDC7", "#E9C46A", "#7ED6A2"  # los de la página
TEXTO, NUMERO = "Bahnschrift SemiCondensed", "Georgia"
# id, nombre, primera vez, cada cuánto, última (segundos). Los mismos tiempos que AV en web/index.html
AVISOS = [("agua", "Runas de agua", 120, 120, 240), ("poder", "Runa de poder", 360, 120, 1200),
          ("oro", "Runas de oro", 240, 240, 1680), ("sab", "Sabiduría", 420, 420, 2520),
          ("stack", "Stack", 115, 60, 895), ("torm", "Tormentor", 900, 900, 900), ("loto", "Lotos", 180, 180, 1080)]
NORMAL = ["agua", "poder", "oro", "sab", "stack", "torm"]  # encendidos si la página no dice otra cosa


def mmss(t):
    return f"{int(t) // 60}:{int(t) % 60:02d}"


def miles(n):
    return f"{n:,}".replace(",", ".")


def reloj(s, passed):
    """Segundos de partida ahora; sigue corriendo entre dos datos de Dota, salvo en pausa."""
    c = s.get("clock")
    return None if c is None else c + (0 if s.get("paused") else min(15, (s.get("age") or 0) + passed))


def lineas(s, passed=0):
    """Qué mostrar: lista de (texto, valor, color), donde valor None es un título. Vacía = no se ve nada."""
    if not s.get("connected"):
        return []
    gs, v = s.get("game_state"), s.get("vista") or {}
    if v.get("age", 0) + passed > 30:
        v = {}  # la página se cerró: mejor nada que algo viejo
    if gs in DRAFT:
        if not v:
            return [("Abre la página del draft", None, MUT)]
        out = []
        if v.get("pct"):
            out.append(("Prob. de ganar", f"{v['pct']}%", OK if v["pct"] >= 50 else WARN))
        if v.get("rows"):
            out.append((v.get("title") or "", None, MUT))
            out += [(a, b, OK if b.startswith("+") else INK) for a, b in v["rows"]]
        return out
    c = reloj(s, passed)
    if gs != LIVE or c is None:
        return []
    on = v["avisos"] if "avisos" in v else NORMAL
    # recién subiste de nivel: qué habilidad subir. La página la quita sola a los pocos segundos
    sube = [(v["sube"], f"Nivel {v['nivel']}", WARN)] if v.get("sube") and v.get("nivel") else []
    nxt = []
    for k, name, first, every, last in AVISOS:
        t = next((t for t in range(first, last + 1, every) if t >= c), None)
        if t is not None and k in on and (k != "stack" or t - c <= 20):  # el stack es cada minuto: solo cuando ya toca
            nxt.append((t - c, name))
    out = sube + [(n, mmss(d), WARN if d <= 30 else INK) for d, n in sorted(nxt)[:3]]
    cost, gold, cd = s.get("buyback"), s.get("gold"), s.get("buyback_cd") or 0
    if c >= 1200 and cost and gold is not None:
        out.append(("Recompra", mmss(cd), MUT) if cd > 0 else ("Recompra", "Lista", OK) if gold >= cost
                   else ("Recompra", f"Faltan {miles(cost - gold)}", WARN))
    if v.get("item"):
        name, left = v["item"]
        out.append((name, f"Faltan {miles(left)}" if left else "Te alcanza", INK if left else OK))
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

    def lineas(self):
        passed = time.monotonic() - self.t
        return lineas(self.s, passed) if self.t and passed < 20 else []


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

    def __init__(self, datos, win, opacidad=.85):
        import tkinter as tk
        self.d, self.win = datos, win
        self.cfg = {"x": .015, "y": .19, "k": 1.0, "dx": .9, "dy": .17, "dk": 1.0}  # fracción de la ventana de Dota; d = draft
        try:
            with open(CFG, encoding="utf-8") as f:
                self.cfg.update({k: float(v) for k, v in json.load(f).items() if k in self.cfg})
        except (OSError, ValueError, TypeError, AttributeError):
            pass
        self.m = ""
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
        win.hotkeys("OM", self.keys.append)

    def zoom(self, d):
        if self.move:
            self.cfg[self.m + "k"] = min(2.0, max(.6, self.cfg[self.m + "k"] + .05 * d))
            self.tick(False)

    def drag(self, e):
        if self.move and self.rect and self.grab:
            x, y, w, h = self.rect
            self.cfg[self.m + "x"] = (e.x_root - self.grab[0] - x) / w
            self.cfg[self.m + "y"] = (e.y_root - self.grab[1] - y) / h
            self.tick(False)

    def save(self):
        try:
            os.makedirs(APPDIR, exist_ok=True)
            with open(CFG, "w", encoding="utf-8") as f:
                json.dump(self.cfg, f)
        except OSError as e:
            print("Overlay: no se pudo guardar la posición:", e, flush=True)

    def tick(self, again=True):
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
        ls = self.d.lineas()
        self.m = "d" if self.d.s.get("game_state") in DRAFT else ""
        if self.move:
            ls = (ls or [("Runa de poder", "0:18", WARN), ("Sabiduría", "2:18", INK), ("Recompra", "Lista", OK)]) + \
                 [("Ctrl+Alt+M para fijar", None, MUT)]
        show = bool(ls) and self.rect and not self.hidden and (front or self.move)
        if bool(show) != self.shown:
            self.shown, self.drawn = bool(show), None
            self.win.show(self.tk.winfo_id(), self.shown)
            self.tk.update_idletasks()  # la posición que se pide con la ventana escondida se pierde
        if show:
            self.draw(ls)
            self.win.style(self.tk.winfo_id(), not self.move)
        if again:
            self.tk.after(250, self.tick)

    @staticmethod
    def destacada(ls):
        """La fila que va en dorado: tu mejor pick, la habilidad que toca o lo que falta menos de 30 segundos."""
        return next((i for i, (_, v, col) in enumerate(ls) if v and (v.startswith(("+", "Nivel")) or (col == WARN and v[0].isdigit() and ":" in v))), None)

    def draw(self, ls):
        x, y, w, h = self.rect
        k = h / 1080 * self.cfg[self.m + "k"]
        px = lambda v: max(1, round(v * k))
        wide, letra = self.SIZE[self.m]
        W, H = px(wide), px(16) + sum(px(24 if v is None else 27) for _, v, _ in ls)
        # dentro de la pantalla y debajo de la barra de héroes, que es lo que lee lector.py
        self.cfg[self.m + "x"] = min(max(self.cfg[self.m + "x"], 0), 1 - W / w)
        self.cfg[self.m + "y"] = min(max(self.cfg[self.m + "y"], .14), 1 - H / h)
        X, Y = x + round(self.cfg[self.m + "x"] * w), y + round(self.cfg[self.m + "y"] * h)
        geo = f"{W}x{H}+{X}+{Y}"
        if (geo, ls) == self.drawn and (self.tk.winfo_x(), self.tk.winfo_y()) == (X, Y):
            return
        self.drawn = (geo, ls)
        self.tk.geometry(geo)
        c, yy = self.cv, px(8)
        c.delete("all")
        c.create_rectangle(0, 0, W, px(4), fill=WARN, width=0)
        oro = self.destacada(ls)
        for n, (text, val, col) in enumerate(ls):
            row = px(24 if val is None else 27)
            if n == oro:
                c.create_rectangle(0, yy, W, yy + row, fill=WARN, width=0)
                col = BG
            mid, size = yy + row // 2, -px(13 if val is None and self.m else 14 if val is None else letra)
            right = 0
            if val is not None:
                i = c.create_text(W - px(10), mid, anchor="e", text=val, fill=col, font=(NUMERO, size, "bold"))
                right = W - c.bbox(i)[0] + px(8)
            i = c.create_text(px(10), mid, anchor="w", text=text, fill=col if col in (WARN, MUT, BG) else INK, font=(TEXTO, size))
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
    o = Overlay(d, win, min(1, max(.3, a.opacidad)))
    print("Overlay listo. Ctrl+Alt+O lo oculta o muestra; Ctrl+Alt+M permite arrastrarlo y cambiar su tamaño con la rueda.", flush=True)
    o.tick()
    o.tk.mainloop()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
