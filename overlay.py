#!/usr/bin/env python3
"""Overlay para Dota 2 en Windows: un recuadro pequeño encima del juego.

Muestra lo que dice tu servidor: en el draft, tu probabilidad y las sugerencias que calcula la página;
en partida, el reloj, tu recompra y tu próximo item. No mira la pantalla ni toca el juego: solo dibuja
una ventana que deja pasar los clics. Dota debe estar en ventana sin bordes.

  Ctrl+Alt+O  ocultar o mostrar
  Ctrl+Alt+P  mover: arrastra, usa la rueda para el tamaño, y otra vez Ctrl+Alt+P para fijarlo

Los retratos son los de Draftor si vienen con el programa; si no, los de Dota. Los iconos de items y habilidades se
descargan una vez de los servidores de Steam y quedan guardados. Si falta OpenCV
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

VERSION = 17
WIN = sys.platform == "win32"
APPDIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "DotaDraft")
CFG = os.path.join(APPDIR, "overlay.json")
WEB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "web")  # donde están los retratos propios, si los hay
CDN = "https://cdn.cloudflare.steamstatic.com/apps/dota2/images/dota_react/"
E = "DOTA_GAMERULES_STATE_"
DRAFT, LIVE = (E + "HERO_SELECTION", E + "STRATEGY_TIME"), E + "GAME_IN_PROGRESS"
BG, LINE, INK, MUT, WARN, OK = "#0A0D13", "#252D39", "#F5F6FA", "#9CAABC", "#FFCE70", "#62E4C0"  # los de la página
TEXTO, NUMERO = "Segoe UI Semibold", "Segoe UI"
# id, nombre, primera vez, cada cuánto, última (segundos). Los mismos tiempos que AV en web/js/partida.js
AVISOS = [("agua", "Runas de agua", 120, 120, 240), ("poder", "Runa de poder", 360, 120, 36000),
          ("oro", "Runas de oro", 240, 240, 36000), ("sab", "Sabiduría", 420, 420, 36000),
          ("stack", "Stack", 115, 60, 895), ("torm", "Tormentor", 900, 900, 900), ("loto", "Lotos", 180, 180, 1080),
          ("neu", "Neutrales nuevos", 900, 900, 1800), ("neu4", "Neutrales nuevos", 3000, 3000, 3000),
          ("cata", "Catapulta", 300, 300, 1500), ("cata2", "Catapulta", 1800, 150, 36000),
          ("noche", "Noche", 300, 600, 36000), ("dia", "Día", 600, 600, 36000)]
NORMAL = ["agua", "poder", "oro", "sab", "stack", "torm", "neu", "neu4", "cata", "cata2", "noche", "dia", "rosh", "alijo", "vari"]  # encendidos si la página no dice otra cosa

CERCA = {"stack": 20, "cata": 45, "cata2": 45, "neu": 120, "neu4": 120}  # estos solo salen cuando ya casi tocan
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


EJEMPLO = [("Runa de poder", "0:18", WARN, "poder"), ("Sabiduría", "2:18", INK, "sab"), ("Recompra", "Lista", OK, "rec")]


def prueba(s, passed=0):
    """La página pidió ver dónde sale el overlay. Durante una partida no hace falta: ya se ve."""
    return (s.get("prueba") or 0) > passed and not (s.get("connected") and s.get("game_state") in (*DRAFT, LIVE))


def lineas(s, passed=0):
    """Qué mostrar: lista de (texto, valor, color, icono). Valor None es un título. Vacía = no se ve nada."""
    if prueba(s, passed):
        return [("Ejemplo de Draftor", None, MUT, "")] + EJEMPLO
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
    if "vari" in on and s.get("vivo", True) and (s.get("varita") or 0) >= 8 and s.get("vida") is not None and s["vida"] <= 35:
        sube.insert(0, ("Usa la varita", f"{s['varita']} cargas", WARN, "items/magic_wand"))
    c, nxt = math.floor(c), []  # como el reloj del juego: si marca 1:40, para las 2:00 faltan 20
    for k, name, first, every, last in AVISOS:
        t = next((t for t in range(first, last + 1, every) if t >= c), None)
        if t is not None and (k in on or k in RUNAS) and t - c <= CERCA.get(k, 1e9):
            nxt.append((t - c, name, k))
    if len(cielo := [x for x in nxt if x[2] in ("noche", "dia")]) == 2:
        nxt.remove(max(cielo))  # solo el cambio que sigue
    out = callada + sube + [(n, mmss(d), WARN if d <= 30 else INK, k) for d, n, k in sorted(nxt)]
    ro = s.get("roshan") if "rosh" in on else None
    if ro:
        if ro.get("vence") and c < ro["vence"]:
            out.append(("Aegis", mmss(ro["vence"] - c), WARN if ro["vence"] - c <= 60 else MUT, "items/aegis"))
        if c < ro["desde"]:
            out.append(("Roshan", mmss(ro["desde"] - c), WARN if ro["desde"] - c <= 30 else INK, "rosh"))
        else:
            out.append(("Roshan quizá vivo", mmss(ro["hasta"] - c), INK, "rosh") if c < ro["hasta"] else ("Roshan", "Vivo", OK, "rosh"))
    if "alijo" in on and s.get("alijo") and (s.get("alijo_s") or 0) >= 45 and s.get("vivo", True):
        out.append(("En el alijo", f"{len(s['alijo'])} item" + ("s" if len(s["alijo"]) > 1 else ""), WARN, "items/" + s["alijo"][0]))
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
    if v.get("tip"):  # un consejo corto: la página lo quita sola
        t, det, i = v["tip"]
        out += [(t, None, WARN, i)] + ([(det, None, INK, "")] if det else [])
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

    def roshan(self):
        """Ctrl+Alt+R: acaba de morir Roshan. El servidor pone la hora."""
        try:
            d = json.dumps({"que": "murio", "match_id": self.s.get("match_id") or ""}).encode()
            with self.open(urllib.request.Request(self.url.split("/gsi/")[0] + "/gsi/roshan", data=d, headers={"Content-Type": "application/json"}), timeout=4):
                pass
        except Exception as e:
            print("Overlay: no se pudo avisar lo de Roshan:", e, flush=True)

    def vivo(self):
        return bool(self.t) and time.monotonic() - self.t < 20

    def prueba(self):
        return bool(self.t) and prueba(self.s, time.monotonic() - self.t)

    def lineas(self):
        passed = time.monotonic() - self.t
        return lineas(self.s, passed) if self.t and passed < 20 else []


def dibujo(k):
    """Símbolo propio de cada aviso, 128 x 128 con transparencia. None si no hay."""
    k, m = k.rstrip("24"), np.zeros((128, 128, 4), np.uint8)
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
    elif k == "noche":
        cir(60, 64, 50, "B9C4F5"); cv2.circle(m, (84, 50), 42, (0, 0, 0, 0), -1)
    elif k == "dia":
        for a in range(0, 360, 45):
            t = np.deg2rad(a); cv2.line(m, (64, 64), (round(64 + 56 * np.cos(t)), round(64 + 56 * np.sin(t))), col("FFC857"), 11)
        cir(64, 64, 33, "FFDF8E")
    elif k == "rec":
        cv2.ellipse(m, (64, 66), (42, 42), 0, -50, 215, col("7ED6A2"), 17); pol([(64, 2), (110, 26), (68, 62)], "7ED6A2")
    elif k == "neu":
        pol([(64, 6), (114, 35), (114, 93), (64, 122), (14, 93), (14, 35)], "2F7D4F"); pol([(64, 24), (98, 62), (64, 104), (30, 62)], "9BE28A")
        cv2.line(m, (64, 30), (64, 100), col("2F7D4F"), 7)
    elif k == "cata":
        cv2.line(m, (20, 96), (100, 30), col("D8A25E"), 14); cir(102, 28, 16, "C9D3DA"); pol([(14, 84), (114, 84), (106, 100), (22, 100)], "9A6A34")
        for x in (36, 92):
            cir(x, 104, 17, "E6BC80"); cir(x, 104, 7, "6B4720")
    elif k == "rosh":
        pol([(10, 10), (46, 40), (30, 62)], "E8D9B5"); pol([(118, 10), (82, 40), (98, 62)], "E8D9B5")
        pol([(36, 34), (92, 34), (104, 72), (80, 118), (48, 118), (24, 72)], "C4573B")
        pol([(36, 62), (58, 72), (40, 78)], "FFE08A"); pol([(92, 62), (70, 72), (88, 78)], "FFE08A"); pol([(50, 94), (78, 94), (64, 110)], "4A1A12")
    elif k == "talento":
        for a, b in (((64, 122), (64, 14)), ((64, 98), (24, 66)), ((64, 98), (104, 66)), ((64, 64), (34, 34)), ((64, 64), (94, 34))):
            cv2.line(m, a, b, col("E9C46A"), 12)
    else:
        return None
    return m


def iniciales(k):
    """Ficha con las iniciales, para cuando las imágenes están apagadas o falta una."""
    p = re.split(r"[/_]", k)[1:] or ["?"]
    if k.startswith("abilities/") and len(p) > 1:
        p = p[1:]
    t = ("".join(w[:1] for w in p) if len(p) > 1 else p[0])[:3].upper()
    m = np.zeros((72, 128, 4), np.uint8)
    m[:] = [(0x5C, 0x6B, 0x2F), (0x26, 0x55, 0x6E), (0x80, 0x45, 0x4A), (0x4A, 0x40, 0x74), (0x80, 0x5A, 0x2F)][sum(map(ord, k)) % 5] + (255,)
    (w, h), _ = cv2.getTextSize(t, cv2.FONT_HERSHEY_DUPLEX, 1.5, 3)
    cv2.putText(m, t, ((128 - w) // 2, (72 + h) // 2), cv2.FONT_HERSHEY_DUPLEX, 1.5, (250, 246, 245, 255), 3, cv2.LINE_AA)
    return m


class Iconos(threading.Thread):
    """Imágenes del overlay. get da las de Dota, que son las que Flecha busca en la pantalla: se piden a Steam una sola
    vez y quedan en el disco. ver da la que se dibuja: el retrato propio del héroe si viene con el programa. Cada una
    tiene su propia memoria, para que un retrato propio nunca se use para reconocer nada."""
    def __init__(self, carpeta=None, bajar=None):
        super().__init__(daemon=True)
        self.dir, self.bajar = carpeta or os.path.join(APPDIR, "img"), bajar or self.steam
        self.im, self.falta, self.luego, self.hay = {}, [], {}, threading.Event()
        self.propios, self.arte, self.ids = {}, True, None

    def propio(self, k):
        """El retrato de Draftor de heroes/<nombre>, sus iniciales si justo falta ese, o None si el programa no los trae."""
        if k not in self.propios:
            if self.ids is None:
                try:
                    with open(os.path.join(WEB, "heroes-id.json"), encoding="utf-8") as f:
                        self.ids = json.load(f) if os.path.isdir(os.path.join(WEB, "assets", "draftor", "overlay")) else {}
                except (OSError, ValueError):
                    self.ids = {}
            m, i = None, self.ids.get(k[7:])
            if i:
                try:
                    with open(os.path.join(WEB, "assets", "draftor", "overlay", f"{int(i)}.png"), "rb") as f:
                        m = cv2.imdecode(np.frombuffer(f.read(), np.uint8), cv2.IMREAD_UNCHANGED)
                except (OSError, cv2.error):
                    m = None
                if m is not None and m.ndim == 3 and m.shape[2] == 3:
                    m = cv2.cvtColor(m, cv2.COLOR_BGR2BGRA)
                if m is None or m.ndim != 3:
                    m = iniciales(k)
            self.propios[k] = m
        return self.propios[k]

    def ver(self, k):
        """La imagen para dibujar, o None si todavía no llega."""
        if "/" not in k:
            return self.get(k)
        if not self.arte:
            return iniciales(k)
        p = self.propio(k) if k.startswith("heroes/") else None
        return p if p is not None else self.get(k)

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
    if not v.get("flecha") or not s.get("connected") or s.get("game_state") != LIVE or not v.get("sube"):
        return None
    if v.get("sube_ico"):
        return v["sube_ico"], False
    return ("abilities/" + s["poderes"][0], True) if v["sube"].lower() == "un talento" and s.get("poderes") else None


def compara(g, icono, lados):
    """[(parecido, mapa, x0, y0, lado)] del icono en la imagen gris g. Usa solo la franja del centro: arriba va la
    tecla y abajo el maná. En gris, porque así salen los poderes no aprendidos."""
    t, out = cv2.cvtColor(icono[:, :, :3], cv2.COLOR_BGR2GRAY), []
    for lado in lados:
        x0, x1, y0, y1 = (round(lado * f) for f in (.06, .94, .28, .74))
        p = cv2.resize(t, (lado, lado), interpolation=cv2.INTER_AREA)[y0:y1, x0:x1]
        if p.shape[0] >= 8 and p.shape[0] <= g.shape[0] and p.shape[1] <= g.shape[1] and p.std() >= 2:
            m = np.nan_to_num(cv2.matchTemplate(g, p, cv2.TM_CCOEFF_NORMED), nan=-1, posinf=-1, neginf=-1)
            out.append((float(m.max()), m, x0, y0, lado))
    return out


def claro(barra, icono, k):
    """(x, y, lado) de un poder que se ve bien, o None. El tamaño cambia con la cantidad de poderes del héroe."""
    r = compara(cv2.cvtColor(barra, cv2.COLOR_BGR2GRAY), icono, sorted({round(n * k) for n in range(44, 79, 2)}))
    v, m, x0, y0, lado = max(r, key=lambda c: c[0], default=(0, None, 0, 0, 0))
    if v < .89:  # el correcto suele dar .92 o más; el que más se parece de otros héroes, .87
        return None
    y, x = np.unravel_index(m.argmax(), m.shape)
    return int(x) - x0, int(y) - y0, lado


def en_fila(barra, icono, guia, sentido, k):
    """Un poder oscuro o casi liso: se busca solo en la fila de otro que sí se ve, y tiene que ganar por mucho.
    Mira solo donde puede haber una casilla, a la derecha (1) o a la izquierda (-1) de la guía según el orden de Dota."""
    gx, gy, gl = guia
    d = max(3, round(6 * k))
    alto = max(0, gy + round(gl * .28) - d)  # solo la franja del centro, unos píxeles arriba o abajo
    g = cv2.cvtColor(barra[alto:gy + round(gl * .74) + 2 * d], cv2.COLOR_BGR2GRAY)
    r = compara(g, icono, range(max(8, gl - round(2 * k)), gl + round(6 * k) + 1))
    if not r:
        return None
    puntos, otro = [], -1
    for _, m, x0, y0, lado in r:
        col = m.max(axis=0)
        paso = sentido * (np.arange(len(col)) - x0 - gx) / gl  # distancia a la guía, en iconos
        n = np.maximum(1, np.round(paso / 1.25))
        col[(n > 6) | (paso < 1.15 * n) | (paso > 1.34 * n)] = -1
        x = int(col.argmax())
        puntos.append((float(col[x]), x - x0, int(m[:, x].argmax()) - y0 + alto, lado))
        col[max(0, x - lado * 2 // 3):x + lado * 2 // 3] = -1
        otro = max(otro, float(col.max()))
    v, x, y, lado = max(puntos)
    return (x, y, lado) if v >= .78 and v - otro >= .1 else None


def sigue(barra, icono, p, k):
    """¿El poder sigue donde estaba? Más tolerante que buscarlo: la flecha ya está dibujada al lado."""
    x, y, lado = p
    d = max(2, round(3 * k))
    y0, x0 = max(0, y + round(lado * .28) - d), max(0, x + round(lado * .06) - d)
    g = cv2.cvtColor(barra[y0:y + round(lado * .74) + d, x0:x + round(lado * .94) + d], cv2.COLOR_BGR2GRAY)
    r = compara(g, icono, [lado])
    return bool(r) and r[0][0] >= .7


def ubicar(barra, icono, otros, k):
    """(x, y, lado) del poder en la imagen de la barra, o None si no está claro.
    otros: [(icono, sentido)] de los demás poderes; sentido 1 si el que buscas va a su derecha, -1 si a la izquierda."""
    p = claro(barra, icono, k)
    if p:
        return p
    for o, sentido in otros:
        guia = claro(barra, o, k)
        if guia:
            return en_fila(barra, icono, guia, sentido, k)
    return None


class Flecha:
    """Marco y flecha sobre el poder que toca subir. Viene apagada: es lo único que mira la pantalla en partida
    (la barra de poderes, y solo con un punto sin gastar). Se enciende en los ajustes de la página."""
    NADA = "#010203"  # color que Windows deja transparente

    def __init__(self, raiz, win, iconos):
        import tkinter as tk
        self.win, self.ic, self.sct = win, iconos, None
        self.que, self.pos, self.luego, self.fallos, self.puesta, self.geo, self.visto = None, None, 0, 0, False, None, None
        self.t = t = tk.Toplevel(raiz)
        t.title("Flecha Draftor")
        t.overrideredirect(True)
        t.attributes("-topmost", True)
        t.attributes("-transparentcolor", self.NADA)
        self.cv = tk.Canvas(t, bg=self.NADA, highlightthickness=0)
        self.cv.pack(fill="both", expand=True)
        t.update_idletasks()
        win.show(t.winfo_id(), False)

    def busca(self, que, rect, poderes):
        x, y, w, h = rect
        k, m = h / 1080, self.ic.get(que[0])
        if m is None:
            return None
        self.sct = self.sct or getattr(mss, "MSS", mss.mss)()
        caja = {"left": x + round(w / 2 - 480 * k), "top": y + h - round(180 * k), "width": round(960 * k), "height": round(130 * k)}
        l = ["abilities/" + n for n in poderes]
        yo = l.index(que[0]) if que[0] in l else -1
        otros = [(self.ic.get(n), 1 if i < yo else -1) for i, n in enumerate(l) if i != yo and yo >= 0]
        otros = [o for o in otros if o[0] is not None]
        barra = np.ascontiguousarray(np.asarray(self.sct.grab(caja))[:, :, :3])
        p = self.visto if self.visto and sigue(barra, m, self.visto, k) else ubicar(barra, m, otros, k)
        self.visto = p
        if not p:
            return None
        px, py, lado = caja["left"] + p[0], caja["top"] + p[1], p[2]
        return (px - round(113 * k), py + lado // 2 - round(29 * k), round(58 * k), True) if que[1] else (px, py, lado, False)

    def paso(self, s, rect):
        """rect es la ventana de Dota si está al frente, o None."""
        que, ya = objetivo(s) if rect else None, time.monotonic()
        if s.get("game_state") == LIVE:
            for n in s.get("poderes") or []:
                self.ic.get("abilities/" + n)  # se descargan desde ya, para no esperar al subir de nivel
        if (que, rect) != self.que:
            self.que, self.pos, self.luego, self.fallos, self.visto = (que, rect), None, 0, 0, None
        if que and ya >= self.luego:
            p = self.busca(que, rect, s.get("poderes") or [])
            self.luego = ya + (1.5 if p else .7)
            self.fallos = 0 if p else self.fallos + 1
            if p or self.fallos >= 3:  # miraste otra unidad o algo tapa la barra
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
        m, arriba = max(3, round(5 * k)), round(78 * k)  # sobre el poder queda libre el botón "+" de Dota
        W, H = lado + 2 * m, lado + m + arriba
        geo, self.sitio = f"{W}x{H}+{x - m}+{y - arriba}", (x - m, y - arriba)
        if (geo, sube) == self.geo:
            return
        if not self.geo or self.geo[0] != geo:
            self.t.geometry(geo)
        self.geo = (geo, sube)
        c, g = self.cv, max(2, round(3 * k))
        c.delete("all")
        (c.create_oval if arbol else c.create_rectangle)(g // 2 + 1, arriba - m + g // 2 + 1, W - g // 2 - 1, H - g // 2 - 1, outline=OK, width=g)
        cx, y0, a = W // 2, round((2 if sube else 7) * k), round(13 * k)
        c.create_polygon(cx - a // 2, y0, cx + a // 2, y0, cx + a // 2, y0 + a * 3 // 4, cx + a, y0 + a * 3 // 4, cx, y0 + a * 7 // 4,
                         cx - a, y0 + a * 3 // 4, cx - a // 2, y0 + a * 3 // 4, fill=OK, outline=BG, width=max(1, round(k)))


def compras(s):
    """Filas del panel de compras: [(nombre, valor, color, icono, caras de rivales)]. Lo que ya sale arriba no se repite."""
    v = s.get("vista") or {}
    t = v.get("tienda") or {}
    if not s.get("connected") or s.get("game_state") != LIVE:
        return []
    arriba = (v.get("item") or [""])[0]
    out = []
    for nombre, nota, ico in [r for r in t.get("sug") or [] if r[0] != arriba][:2]:
        nota = nota.split(",")[0]
        out.append((nombre, "Te alcanza" if nota == "Ya te alcanza" else nota, OK if nota == "Ya te alcanza" else INK, ico, []))
    for g in t.get("contra") or []:
        for nombre, _, ico in [r for r in g["its"] if r[0] != arriba][:1]:
            out.append((nombre, "", INK, ico, g["h"][:2]))
    return out


class Compras:
    """Qué comprar, pegado debajo del overlay y del mismo ancho. Se oculta y se muestra con Ctrl+Alt+I."""
    def __init__(self, raiz, win, iconos):
        import tkinter as tk
        self.win, self.ic, self.foto = win, iconos, tk.PhotoImage
        self.puesta, self.hecho, self.fotos, self.sitio = False, None, {}, (0, 0)
        self.t = t = tk.Toplevel(raiz)
        t.title("Compras Draftor")
        t.overrideredirect(True)
        t.attributes("-topmost", True)
        t.attributes("-alpha", .85)
        self.cv = tk.Canvas(t, bg=BG, highlightthickness=1, highlightbackground=LINE)
        self.cv.pack(fill="both", expand=True)
        t.update_idletasks()
        win.show(t.winfo_id(), False)

    def paso(self, filas, caja, rect):
        """caja: (x, y, ancho, alto, escala) del overlay de arriba, o None si no se está viendo."""
        ver = bool(filas and caja)
        if ver != self.puesta:
            self.puesta, self.hecho = ver, None
            self.win.show(self.t.winfo_id(), ver)
            self.t.update_idletasks()
        if ver:
            self.dibuja(filas, caja, rect)
            self.win.style(self.t.winfo_id(), True)
            self.win.place(self.t.winfo_id(), *self.sitio)

    def imagen(self, k, w, h):
        m = self.ic.ver(k) if self.ic and k else None
        if m is None:
            return None
        if (k, w, h) not in self.fotos:
            self.fotos[k, w, h] = self.foto(master=self.t, data=self.ic.celda(m, w, h), format="png")
        return self.fotos[k, w, h]

    def dibuja(self, filas, caja, rect):
        X, Y, W, H0, k = caja
        px = lambda v: max(1, round(v * k))
        alto, iw = px(31), px(50) if self.ic else 0
        H, y = px(30) + alto * len(filas) + px(4), Y + H0 + px(6)
        if y + H > rect[1] + rect[3]:  # no cabe abajo: va encima, o al lado si tampoco cabe
            y = Y - H - px(6)
        self.sitio = (X, y) if y >= rect[1] else (X + W + px(6) if X + 2 * W < rect[0] + rect[2] else X - W - px(6), Y)
        listas = [bool(self.imagen(i, iw, alto)) for *_, i, _ in filas] if self.ic else []
        caras = [bool(self.imagen(i, px(40), px(23))) for *_, hs in filas for i in hs]
        clave = (filas, listas, caras, W, H, k)
        if clave == self.hecho:
            return
        self.hecho = clave
        if len(self.fotos) > 80:
            self.fotos.clear()
        self.t.geometry(f"{W}x{H}+{self.sitio[0]}+{self.sitio[1]}")
        c = self.cv
        c.delete("all")
        c.create_text(px(10), px(16), anchor="w", text="Qué comprar", fill=MUT, font=(TEXTO, -px(14)))
        yy = px(30)
        for nombre, val, col, ico, hs in filas:
            mid, fin = yy + alto // 2, W - px(10)
            f = self.imagen(ico, iw, alto) if iw else None
            if f:
                c.create_image(0, yy, anchor="nw", image=f)
            for i in hs:
                f = self.imagen(i, px(40), px(23))
                if f:
                    c.create_image(fin, mid, anchor="e", image=f)
                    fin -= px(43)
            if val:
                i = c.create_text(fin, mid, anchor="e", text=val, fill=col, font=(NUMERO, -px(15), "bold"))
                fin = c.bbox(i)[0]
            i = c.create_text(iw + px(8), mid, anchor="w", text=nombre, fill=INK, font=(TEXTO, -px(17)))
            while nombre and c.bbox(i)[2] > fin - px(6):
                nombre = nombre[:-1]
                c.itemconfigure(i, text=nombre.rstrip() + "…")
            yy += alto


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
        self.cfg = {"x": .015, "y": .19, "k": 1.0, "dx": .9, "dy": .17, "dk": 1.0, "compras": 1.0}  # fracción de la ventana de Dota; d = draft
        try:
            with open(CFG, encoding="utf-8") as f:
                self.cfg.update({k: float(v) for k, v in json.load(f).items() if k in self.cfg})
        except (OSError, ValueError, TypeError, AttributeError):
            pass
        self.m, self.error = "", ""
        self.hidden = self.move = self.shown = False
        self.keys, self.rect, self.drawn, self.grab = [], None, None, None
        self.tk = r = tk.Tk()
        r.title("Overlay Draftor")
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
        self.compras = Compras(r, win, iconos)
        self.caja = None
        win.hotkeys("OPIR", self.keys.append)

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
            tecla = self.keys.pop(0)
            if tecla == "O":
                self.hidden = not self.hidden
            elif tecla == "R":
                threading.Thread(target=self.d.roshan, daemon=True).start()
            elif tecla == "I":
                self.cfg["compras"] = 0.0 if self.cfg["compras"] else 1.0
                self.save()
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
        arte = ((self.d.s.get("vista") or {}).get("arte")) is not False
        if self.ic and arte != self.ic.arte:  # imágenes encendidas o apagadas en Ajustes
            self.ic.arte, self.drawn, self.compras.hecho = arte, None, None
            self.fotos.clear()
            self.compras.fotos.clear()
        self.m = "d" if self.d.s.get("game_state") in DRAFT else ""
        if self.move:
            ls = (ls or EJEMPLO) + \
                 [("Ctrl+Alt+P para fijar", None, MUT, "")]
        ver = self.d.prueba()
        if ver and not self.rect:  # Dota todavía no se ha visto: se usa la pantalla entera
            self.rect = (0, 0, self.tk.winfo_screenwidth(), self.tk.winfo_screenheight())
        show = bool(ls) and self.rect and (ver or not self.hidden and (front or self.move))
        if bool(show) != self.shown:
            self.shown, self.drawn = bool(show), None
            self.win.show(self.tk.winfo_id(), self.shown)
            self.tk.update_idletasks()  # la posición que se pide con la ventana escondida se pierde
        if show:
            self.draw(ls)
            self.win.style(self.tk.winfo_id(), not self.move)
            self.win.place(self.tk.winfo_id(), *self.caja[:2])
        self.compras.paso(compras(self.d.s) if show and self.cfg["compras"] and self.d.vivo() else [], self.caja if show else None, self.rect)

    @staticmethod
    def destacada(ls):
        """La fila que va en dorado: tu mejor pick, la habilidad que toca o lo que falta menos de 30 segundos."""
        return next((i for i, (_, v, col, _) in enumerate(ls) if v and (v.startswith(("+", "Nivel")) or (col == WARN and v[0].isdigit() and (":" in v or v.endswith("cargas"))))), None)

    def icono(self, k, w, h):
        if (k, w, h) not in self.fotos:
            self.fotos[k, w, h] = self.foto(master=self.tk, data=self.ic.celda(self.ic.ver(k), w, h), format="png")
        return self.fotos[k, w, h]

    def draw(self, ls):
        x, y, w, h = self.rect
        k = h / 1080 * self.cfg[self.m + "k"]
        px = lambda v: max(1, round(v * k))
        wide, letra = self.SIZE[self.m]
        iw, ih = self.ICONO[self.m] if self.ic else (0, 27)
        alto = [px(24 if v is None else ih if i else 27) for _, v, _, i in ls]
        W, H = px(wide + iw - (20 if iw else 0)), px(16) + sum(alto)
        pics = [self.ic.ver(i) is not None if self.ic and i else False for *_, i in ls]
        # dentro de la pantalla y debajo de la barra de héroes, que es lo que lee lector.py
        self.cfg[self.m + "x"] = min(max(self.cfg[self.m + "x"], 0), 1 - W / w)
        self.cfg[self.m + "y"] = min(max(self.cfg[self.m + "y"], .14), 1 - H / h)
        X, Y = x + round(self.cfg[self.m + "x"] * w), y + round(self.cfg[self.m + "y"] * h)
        self.caja = (X, Y, W, H, k)
        geo = f"{W}x{H}+{X}+{Y}"
        if (geo, ls, pics) == self.drawn:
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
    print("Overlay listo. Ctrl+Alt+O lo oculta o muestra; Ctrl+Alt+P permite arrastrarlo y cambiar su tamaño con la rueda; Ctrl+Alt+I oculta o muestra qué comprar.", flush=True)
    o.tick()
    o.tk.mainloop()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
