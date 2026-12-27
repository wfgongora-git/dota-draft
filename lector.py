#!/usr/bin/env python3
"""Lector de pantalla para el asistente de draft de Dota 2 (corre en tu PC con Windows).

Solo mira la pantalla mientras Dota avisa (Game State Integration) que estás en la
selección de héroes. No toca el juego ni su memoria.

- Picks: la barra de arriba muestra el retrato del héroe en la casilla de cada jugador.
  Se compara con los retratos oficiales. Las 5 de la izquierda son Radiant y las 5 de
  la derecha, Dire.
- Posiciones: la etiqueta bajo el nombre de cada compañero (Off Lane, Support...).
- Bans: casillas apagadas y tachadas del panel de héroes que nadie tiene arriba.

Envía los IDs de los héroes a tu servidor (POST /gsi/picks).

Uso normal: doble clic en iniciar-lector.bat. Además:
  py -3 lector.py --calibrar           guarda diagnostico.png con lo que ve ahora mismo
  py -3 lector.py --imagen captura.png lo mismo, con una captura guardada
"""
import argparse, base64, json, os, sys, time, urllib.request
from datetime import datetime

import cv2
import numpy as np

VERSION = 3
APPDIR = os.path.dirname(os.path.abspath(__file__))  # todo queda junto a este archivo
LOG = os.path.join(APPDIR, "lector.log")
CDN = "https://cdn.cloudflare.steamstatic.com"

# --- Medidas a 1080 de alto. La X se cuenta desde el centro de la pantalla. ---
SLOTS = {"radiant": [-691, -567, -443, -319, -195], "dire": [192, 317, 443, 567, 691]}
PATCH_W, PATCH_H, PATCH_Y = 66, 46, 14          # centro de la casilla: evita bordes inclinados e insignias
WORK = 0.5                                      # se compara a media resolución: rápido y suficiente
PORTRAIT_H = (66, 70, 75, 80, 86)               # altos probados para el retrato completo
BLOCKS = [("str", 134, 6), ("agi", 455, 6), ("int", 776, 6), ("all", 1097, 4)]
PITCH_X, PITCH_Y, TILE_W, TILE_H, TOP = 51.2, 83.0, 44, 74, 210
MIN_SCORE, MIN_GAP = 0.62, 0.08                 # parecido mínimo y ventaja sobre el segundo héroe
BAN_STD, BAN_MAX, BAN_RED = 20.0, 115, 15.0      # casilla tachada: sin contraste, apagada y rojiza
SELECTION = {"DOTA_GAMERULES_STATE_HERO_SELECTION", "DOTA_GAMERULES_STATE_STRATEGY_TIME"}
EMPTY, UNKNOWN = 0, -1

# Etiquetas de posición tal como las dibuja Dota en inglés, recortadas de una captura a 1080p:
# 1 Safe Lane, 2 Mid Lane, 3 Off Lane, 4 Support, 5 Hard Support
ROLE_Y0, ROLE_Y1, ROLE_HALF, ROLE_MIN = 100, 128, 60, 0.72
ROLE_PNG = {
    1: (
        "iVBORw0KGgoAAAANSUhEUgAAAEcAAAAPCAAAAACT0I3CAAACjElEQVQ4EW3Bb0jcBQDG8e/T+Wecxxw5A4cEthfeBj/2Lk6zERGl"
        "FhhEo14EG+jc4CY7X9j2Il/IWPSXkJF7M64XeyGUEJgaLgZFavkmt92Kzdakm4baMcZu1sz59Dsr2ZGfjxICCRESIBAIUyBMyBgT"
        "MhgMBhswNmA1CIRM1yPQj1B0RRhR4KbHLv8MGGNCxoAx2IRsDFaDEMgHduVj9KO650v4YUr8oyGe+e2WAYPpvDxpMBiDMWBssBpB"
        "oH3P5JfrZsdEx/VvVHuLf72au4gpMKbjyhTGgDHYgDHGagQhH/9jYff6GcSxiRksiJdl1qluXf5xzlW1C0uAac98Z8zesksP2Pb4"
        "tdrtGXB1XXYeq0EkSz86nl/cvTQI6JWdX/0i056PxIZyz8ZXlz/fX5979MZFjDsyU5gj+UhscOmpxF2VrZ3Rc3t/r5odsRISKfLL"
        "dReuCgEvPXHla0C0RoZ5/ddvqw98vF5yNH3XqD0zCQa3RYYqjkxM0nHj6hvvr5d2D9xWQKgX+igw8GTzT5/SEq+ILJ4leXPkhUQe"
        "YqPTQM/MONAar4gsDlSmTq1x8K9cIg+x0WkFQG9fL31sMPDarg+bmoZm22rOkrw5sj9xHpgn1DMzDk83fTb7cs1AZerUGgfXsonz"
        "wDwKKDtBOttLHwXb66fpXE237vmAw+X9Ss59EU1d+J6WMUJvXvoSXtzznjrL+ytTp+9z6MFQ9/g0LWMo4C2ls/wn3hYpyaXvKbmD"
        "O9G3dWxu2EFzVNlzhE6Ww8q7XTu4Ez1d1fXOCof4JGiOKnsOBWwyBaUlf2KIrlDEbKq4Z0A8TAGbzAYB5n/MQ4woooCtmC2YTUYU"
        "UcBWTEimmAkJAxZF/gZ5gxjUiXWhnAAAAABJRU5ErkJggg=="),
    2: (
        "iVBORw0KGgoAAAANSUhEUgAAAEQAAAAPCAAAAAB45zbBAAACm0lEQVQ4EX3B70/UBQDH8fen05DgwIYysgeuLVBWrVTEO38Ut5U0"
        "YA61SMeSB07HUNcm/0ZkG4s1Nh+Ina7aam7Rsu2Yp0g/1Aed0jq1/HFoic1fqKDI99P3pFZzs9dLjUIIIYFESCCmmTxjCAAbYwwB"
        "GBMYYzUiCaFW+m8JWYiQMHnWy2O/GmMDxsYYm0AmwNhqQpsA71sT/ea69Or4MQGrxk+w7FKOkBKkDF7/y0nAxsbYGGxjW01tXDgs"
        "lkbKxo7dl14v+3ISZq/Ofc+C0etgqIkOYGjODmOMMTYG29gEVhNtfZKWLGQ/iIaS3HciMef3QZXdnoAnn70/r2gAQ3N2GFvzZ54J"
        "mFmem1t0znbpvCt/Blaj2vpEvOJA69AFUPNvC7++O3flpeJDbrh4ytUv3IyUXB0weG122PDWnUjRVzdfWnxHM6b2sazq2uxzaauR"
        "jUcuLy/rJ1HxKaLlh2cK06tHCsq/5c2Lw9GGgzeIPZUyeF32FDbmtSdSszYcz7D+/Nl1u4PI5r1jihF//o/neqFuSRfQ+UVuR6a6"
        "O1HZy5bT6VXVvdDwdJJQR2YQqKsqiozuibZ/MEXL5LXa21B8MKMYdI71AjtHPwHt7Lta/+LQ0IpXPmLL6XRtTQ80lSYJdWQGoWb5"
        "gfP1FXui7bse0PJgpPZz4AqKQSdw7+dFXZjyTT3jtCZZumIXW7PpyPbjRwvfnkoS2nbyMCQWfOx3C3YXt384SctUf0fqJ+oOoTgm"
        "NOO9Iz8ClWu6yFuceJ/2Mynm15cElyNJQjsK4G7P5lJuFXaXbO2e4B1/VvVGoUb2ozgPmcqzPGQwjzdrgpAJCTAhxZlmMc1g/kvm"
        "ESZP5BlQnEeZfxkEmP+lGOIfJiTyzDSLv5nH+gsVkS2eTnD4JAAAAABJRU5ErkJggg=="),
    3: (
        "iVBORw0KGgoAAAANSUhEUgAAAD8AAAAPCAAAAAB2TkiuAAACZklEQVQoFV3B20sUaADG4d+LDbqmSIJs1EVbFyl0lYO2jUQRHaS7"
        "DbID1Dgu2YktRQj/hgw6WdQSe+VetEREGBFhaZFF2YEdh2TZwpmytCy3AyKp8+6nRkTPo5hAQgIhBEgEEpgZBgwYG4whi7FRbE8e"
        "X9x+LATkZAXi55Le/mUlvf3GYAIbyAI2xjYo1shXJwVzVxUzlnwIlWWpoXllqaEXkEj2YDAG27LB2MaqaiA4zn6gVVpYnbzNopUD"
        "17TxXScb33UBjvc+MBiMMQYbY4yqGoA/hw8QtIpf/70FFG++Mrp+uG903XBfGhxP9YApjaSyzp3/dF7hE0PxgoFXoKoG4BjaOwta"
        "mf/L6ayAmpHxsvE3H0vH37Rj4qkeTN3HnMLzw5WVnxSZ/J1VZW+Ln161Yo3A4LnCOnh5gaWxUwKxIf/8lkw3WzLdAtem7hPYG3Iu"
        "zU7cvef4s76txycjv519r2ikCdqGmoAWWFBzWCC2/9ceT3exI91FUJ+8A6xYnJ/zuq2g/ugEm8ZHKj5BwdVHitIMhw4SHBIcSN4Q"
        "zKlr/6c23Uk83SmgPtkN5csvPV/zY9vsXUcm2TQxUPEXeBBFoZlpLYCWVN+/qYXVgxepzVxXPHODYHfqFqwsPcO23D8Kdh2dcM3k"
        "5T0dj1ndgaJAM0ELwuintUV8/rsLJTIdJDIdBPtyYfR0oogPP5wo2nlijM0+V7omXy/arChBpKnFAmEEeWMgEN/JG7MBAwYDtqIE"
        "QoCYIqYJEN+wyBKYwATGqFwEQiBmCAsQ3zFgphkwBpUjAiEQM4QRU8QXZoqZYmEwYP8PCjMSQHAjDuoAAAAASUVORK5CYII="),
    4: (
        "iVBORw0KGgoAAAANSUhEUgAAAD8AAAAPCAAAAAB2TkiuAAACa0lEQVQoFV3B/2vUdQDH8edruznnSTI9htCFMFYoGCbdQYE/KFFQ"
        "TrZbpRISmaA/hdAPvdd/MPCnIoL5BX9IJGu6z9RRSFDQYpGKGip9mojbLWHmLpvhpnX36vO5EXg9HuqVhOS+ESSQSAgwmISNMTY4"
        "gXECGydUkkBNvMlJCQStj1hkUk6AwcY1bJzAOKWSJNS2DU5KiI5ihvhXwIABG2ODsXEK2ziBVVKC7Qxtzp0S0quT11n5B3XGgI2N"
        "MTZOYBt709xlW31I4qkXh5r6Tkmo5+dbQMvKGeiYyayay9XKJrNqLlebMnZT/u59L+mY7JxZunl24pZVkoQotTDUJNCmFRdnROf6"
        "cwvZl06v2cCfahv/vXMj97Rs7I6f3vhXdmpsXWG+eim/5p+FkQWV6H7icyEhJEExf+Mama2jf2dfjtx7oey1XWd4/adJ1j0z3Nbz"
        "7W29cXHi7bEb1Hpv/2irQOBsN99deVhbNk/quVd+Ob10/0cLuT0DhChG4WAlRDEKB9c/+wlszxz/cLBi9pa/BhUInO0GbnZy6Ryp"
        "vtWf6oMjd3N7BghRTPu+A9UQxbTvO/DC8x/DztoX/YMVs3f6K1CBwLFdJH77TLC86zLvPDrO++e/71k7QLg62rqj+Sjh6mjrjuaj"
        "Lft/GH/yrZGJMFjB797/UlaBut1T34hEV3dzpnJsnuIW7rUfmg0Psi6fqBIeZF0+UXXX1rbq+Njy947cgQ2vVQ/PqkAjtzQ/BExd"
        "iGJSIYpJGGQepwKNLFKmLkQxqRDFJMz/qcgi08DU9Q/HpPqHY+pMIxVZZBqYuvw0dflp/mMe9y/K1jOUXz6WPQAAAABJRU5ErkJg"
        "gg=="),
    5: (
        "iVBORw0KGgoAAAANSUhEUgAAAF0AAAAPCAAAAACjXJzjAAADdElEQVQ4EVXB/3PPBQDH8efr88WXjx0mx4oopVFxhDupMxeNa4x1"
        "py6XVXei8+Xz8a8ov3BlN33TiiMf3VXOUtgmqt3c2PH5ZDYsh+0jDNvn/Wqf7SM8HnpDEiKEhBBCSEggAULkmBxjjDHGBmNjY2Pj"
        "AQEBDgiwyiSQUBBBQgghIYk+EsjA1FsXwJjoPWOMIcDG2BgTQEBgApPFAba1FKRBPSE/eVGIirOnERWN55EACZAF8ziGzeg5YVpa"
        "bGOwMTY2BNg4L3A/VIZCrL69V0iI8tRppOWNrRJCIECY6cPqMCxubabwum0wxhgbGxv/L7D9elc9KhOh4D2+EhJi2bkWoeWNrRoX"
        "bbMihVcf77xLdGzP2Fgd4GVNaXD4sQ5TdDk6KjMme8GOjs6MzaaxHZ74T8bRJ1LFF2OlV0+f1VJEaNwlUTHkG6Hyjjbglb9ay26H"
        "YodvPT3tTvbM5Wcn/xspuFaH8bwRJ67Yz0z/4U5B6e5JM+ki9tuVybPpVKy2gymzbxacPzRt7u3s7xMm9XTXqExIQlJvRKg83AvE"
        "/jgvmBM+rvKTl4gtPHyDGbGjMnjW+HNNRJbtvzdsybdeWX+Bqc/t8apjaaYV18RW/tSmdxua19WecfBO+y9o/iY4Vct9a5oaMBuO"
        "NL46ORa+sot4dYaXp+yA0sIaMPDCwpYfh6zbdqewcgvxZAolqjKJZAolqqa++CmUR/Zs3pGByrZaNH8T/T5ZNWorsKapAVh/RHOT"
        "7a+N2UW8OsNLs7bD4pE15Jiyos8U39lZWLmFeDLNiPe39iaSKUZ8sHXmzO1QEezbXNUFle2HUMlG4OOACW82/gqsOVUPrD9aULyD"
        "twbv1KbqDOF1J+uHVAQ1wLCJzbzds5sNJ+uXFG8h3nxw0IrQLieafx68IvR19KO6E0UrD/ydqMqYVTe/RyUbObgI6PzS9Fl76hiw"
        "vu7P1cO5MXTb0A+/uA7jFw0PLodrgIlLIuHr33UzYz6ZkdVd8e6YL+7NEu+OuX1fL0+VDg0ajsfWfn4NP784u1MlYLCQecTgu2By"
        "BJi8SPguJi9+IEVOPJk2iD5mgAWoBMwjBCbPgOhnHmL6xQ+kyIkn01jkmAEWoAUYzEMEmAEGRJ55wOQkkilyEvvTPGDu0wIwOSZP"
        "gBF9TB+L+8wDBoo6QJiiDh5m8v4DZL7CruHeUkkAAAAASUVORK5CYII="),
}
ROLE_TPL = {k: cv2.imdecode(np.frombuffer(base64.b64decode(v), np.uint8), cv2.IMREAD_GRAYSCALE) for k, v in ROLE_PNG.items()}


def log(*a):
    line = datetime.now().strftime("%H:%M:%S ") + " ".join(str(x) for x in a)
    try:
        print(line, flush=True)
    except UnicodeEncodeError:
        print(line.encode("ascii", "replace").decode(), flush=True)
    try:
        if os.path.exists(LOG) and os.path.getsize(LOG) > 1_000_000:
            os.replace(LOG, LOG + ".old")
        with open(LOG, "a", encoding="utf-8") as f:
            f.write(line + "\n")
    except OSError:
        pass


def http(url, data=None, timeout=4, raw=False):
    req = urllib.request.Request(url, data=json.dumps(data).encode() if data is not None else None,
                                 headers={"Content-Type": "application/json", "User-Agent": f"dota-draft-lector/{VERSION}"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read() if raw else json.load(r)


# cv2.imread/imwrite fallan en Windows si la ruta tiene tildes; esto no.
def imread(path):
    try:
        return cv2.imdecode(np.fromfile(path, np.uint8), cv2.IMREAD_COLOR)
    except (OSError, cv2.error):
        return None


def imwrite(path, img):
    cv2.imencode(os.path.splitext(path)[1], img)[1].tofile(path)


def load_heroes():
    """Lista de héroes de OpenDota, guardada un día."""
    path = os.path.join(APPDIR, "heroes.json")
    try:
        with open(path, encoding="utf-8") as f:
            old = json.load(f)
        if not all("img" in h for h in old):
            old = []
    except (OSError, ValueError):
        old = []
    if old and time.time() - os.path.getmtime(path) < 86400:
        return old
    try:
        hs = [{"id": h["id"], "name": h["localized_name"], "attr": h["primary_attr"], "img": h["img"].split("?")[0]}
              for h in http("https://api.opendota.com/api/heroStats", timeout=30)]
        with open(path, "w", encoding="utf-8") as f:
            json.dump(hs, f)
        return hs
    except Exception as e:
        log("No se pudo actualizar la lista de héroes:", e)
        return old


def load_portraits(heroes):
    """Retratos oficiales de Steam; se descargan una sola vez a la subcarpeta retratos."""
    d = os.path.join(APPDIR, "retratos")
    os.makedirs(d, exist_ok=True)
    out, failed = {}, []
    for h in heroes:
        path = os.path.join(d, h["img"].rsplit("/", 1)[-1])
        img = imread(path)
        if img is None:
            if not failed and not out:
                log("Descargando los retratos de los héroes (solo la primera vez)...")
            try:
                data = http(CDN + h["img"], timeout=15, raw=True)
                with open(path, "wb") as f:
                    f.write(data)
                img = imread(path)
            except Exception:
                pass
        if img is None:
            failed.append(h["name"])
        else:
            extra = imread(os.path.join(d, f"skin_{h['id']}.png"))  # retrato aprendido (ver learn_own)
            out[h["id"]] = [img] if extra is None else [img, extra]
    if failed:
        log("Sin retrato (no se reconocerán):", ", ".join(failed))
    return out


def normalize(frame):
    """Quita bandas negras y lleva la imagen a 1080 de alto."""
    small = frame[::8, ::8].max(axis=2) > 24
    rows, cols = np.flatnonzero(small.mean(1) > .01), np.flatnonzero(small.mean(0) > .01)
    if len(rows) and len(cols):
        my = min(rows[0], small.shape[0] - 1 - rows[-1]) * 8
        mx = min(cols[0], small.shape[1] - 1 - cols[-1]) * 8
        frame = frame[my:frame.shape[0] - my, mx:frame.shape[1] - mx]
    h, w = frame.shape[:2]
    if h != 1080:
        frame = cv2.resize(frame, (round(w * 1080 / h), 1080), interpolation=cv2.INTER_AREA if h > 1080 else cv2.INTER_LINEAR)
    return frame


class Matcher:
    """Reconoce qué héroe hay en una casilla de la barra superior."""

    def __init__(self, portraits):
        self.tpl, self.cache = {}, {}
        for hid, imgs in portraits.items():
            for img in imgs:
                self.add(hid, img)

    def add(self, hid, img):
        self.tpl.setdefault(hid, []).extend(
            cv2.resize(img, (round(img.shape[1] * h / img.shape[0] * WORK), round(h * WORK)), interpolation=cv2.INTER_AREA)
            for h in PORTRAIT_H)
        self.cache.clear()

    def rank(self, patch):
        p = cv2.resize(patch, None, fx=WORK, fy=WORK, interpolation=cv2.INTER_AREA)
        key = (p // 12).tobytes()
        if key not in self.cache:
            if len(self.cache) > 300:
                self.cache.clear()
            self.cache[key] = sorted(((max(float(cv2.matchTemplate(t, p, cv2.TM_CCOEFF_NORMED).max()) for t in ts), hid)
                                      for hid, ts in self.tpl.items()), reverse=True)
        return self.cache[key]

    def read(self, frame):
        """{'radiant': [id|EMPTY|UNKNOWN x5], 'dire': [...]}, y los puntajes para el diagnóstico."""
        cx = frame.shape[1] // 2
        out, info, used = {}, {}, {}
        for team, xs in SLOTS.items():
            out[team], info[team] = [], []
            for i, dx in enumerate(xs):
                x = cx + dx - PATCH_W // 2
                patch = frame[PATCH_Y:PATCH_Y + PATCH_H, x:x + PATCH_W]
                r = self.rank(patch) if self.tpl else []
                s, hid = r[0] if r else (0, UNKNOWN)
                gap = s - r[1][0] if len(r) > 1 else 0
                if s < MIN_SCORE or gap < MIN_GAP:
                    hid = EMPTY if self.empty(frame, cx + dx) else UNKNOWN
                elif hid in used and used[hid][0] >= s:
                    hid = UNKNOWN  # un héroe solo puede estar en una casilla
                else:
                    if hid in used:
                        _, t, j = used[hid]
                        out[t][j] = UNKNOWN
                    used[hid] = (s, team, i)
                out[team].append(hid)
                info[team].append((s, gap))
        return out, info

    @staticmethod
    def empty(frame, x):
        """Sin pick, la casilla es un degradado oscuro (con la medalla en el centro)."""
        edge = np.concatenate([frame[14:44, x - 44:x - 28].reshape(-1, 3), frame[14:44, x + 28:x + 44].reshape(-1, 3)])
        return bool(edge.max(axis=1).mean() < 90 and edge.std(axis=0).mean() < 14)


def read_roles(frame, team):
    """Posición (1 a 5) de cada casilla de tu equipo; 0 si no hay etiqueta (solo salen con roles)."""
    out, cx = [], frame.shape[1] // 2
    for dx in SLOTS[team]:
        g = cv2.cvtColor(frame[ROLE_Y0:ROLE_Y1, cx + dx - ROLE_HALF:cx + dx + ROLE_HALF], cv2.COLOR_BGR2GRAY)
        r = sorted(((float(cv2.matchTemplate(g, t, cv2.TM_CCOEFF_NORMED).max()), k) for k, t in ROLE_TPL.items()), reverse=True)
        out.append(r[0][1] if r[0][0] >= ROLE_MIN and r[0][0] - r[1][0] >= .05 else 0)
    # en una partida con roles no se repite ninguno: si pasa, la lectura no es de fiar
    return [k if out.count(k) == 1 else 0 for k in out]


def layout(heroes):
    """Casilla de cada héroe en el panel: por atributo y en orden alfabético."""
    out = []
    for attr, x0, cols in BLOCKS:
        for i, h in enumerate(sorted((h for h in heroes if h["attr"] == attr), key=lambda h: h["name"].lower())):
            r, c = divmod(i, cols)
            out.append((h, round(x0 + c * PITCH_X), round(TOP + r * PITCH_Y)))
    return out


def is_banned(frame, x, y):
    """Retrato casi apagado, sin contraste y con la raya roja encima."""
    t = frame[y + 4:y + 58, x + 3:x + TILE_W - 3].astype(np.int16)
    g = t.mean(axis=2)
    if g.std() > BAN_STD or g.max() > BAN_MAX:
        return False
    return bool(np.percentile(t[..., 2] - (t[..., 0] + t[..., 1]) / 2, 95) >= BAN_RED)


def panel_visible(frame, tiles):
    """¿Está el panel de héroes en pantalla? Casi todas las casillas tienen retrato."""
    if frame.shape[1] != 1920 or not tiles:
        return False
    g = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
    ok = sum(g[y + 6:y + 58, x + 4:x + 40].std() > 25 and
             abs(float(g[y:y + 60, x + 2:x + 42].mean()) - float(g[y:y + 60, x + TILE_W + 1:x + TILE_W + 6].mean())) > 4
             for _, x, y in tiles)
    return ok >= len(tiles) * .45


class Draft:
    """Estado de una selección. Un cambio cuenta cuando dos capturas seguidas coinciden."""

    def __init__(self):
        self.slots = {"radiant": [EMPTY] * 5, "dire": [EMPTY] * 5}
        self.prev = None
        self.ban_seen = {}
        self.roles = [0] * 5

    def step(self, slots, bans):
        if self.prev:
            for t in slots:
                for i, now in enumerate(slots[t]):
                    if now != self.prev[t][i] or now == self.slots[t][i]:
                        continue
                    if now == UNKNOWN and self.slots[t][i] > 0:
                        continue  # una animación tapa el retrato: se queda lo que ya se sabía
                    self.slots[t][i] = now
        self.prev = slots
        for hid in bans:
            self.ban_seen[hid] = self.ban_seen.get(hid, 0) + 1

    def add_roles(self, roles):
        """Las etiquetas pueden taparse al elegir héroe: se queda la mejor lectura."""
        if sum(map(bool, roles)) > sum(map(bool, self.roles)):
            self.roles = roles

    def result(self):
        picked = {h for t in self.slots.values() for h in t if h > 0}
        return {"radiant": list(self.slots["radiant"]), "dire": list(self.slots["dire"]), "roles": list(self.roles),
                "bans": sorted(h for h, n in self.ban_seen.items() if n >= 2 and h not in picked)}


def learn_own(draft, matcher, frame, st, heroes):
    """Las skins especiales cambian el retrato. Dota sí nos dice cuál es tu héroe: si en tu equipo
    hay una sola casilla sin reconocer, es la tuya, y se guarda su retrato para la próxima vez."""
    team = draft.slots.get(st.get("team"))
    hid = next((h["id"] for h in heroes if h["id"] == st.get("hero_id")), 0)
    if not team or not hid or hid in team or team.count(UNKNOWN) != 1 or EMPTY in team:
        return
    i = team.index(UNKNOWN)
    team[i] = hid
    x = frame.shape[1] // 2 + SLOTS[st["team"]][i]
    crop = frame[5:71, x - 50:x + 50].copy()
    matcher.add(hid, crop)
    imwrite(os.path.join(APPDIR, "retratos", f"skin_{hid}.png"), crop)
    log("Aprendí el retrato de tu héroe con esa skin.")


class Screen:
    """Captura el monitor donde está Dota (lo busca solo)."""

    def __init__(self, monitor=0):
        import mss
        self.sct = getattr(mss, "MSS", mss.mss)()
        self.fixed, self.current = monitor, monitor

    def grab(self, i):
        return normalize(np.ascontiguousarray(np.asarray(self.sct.grab(self.sct.monitors[i]))[:, :, :3]))

    def frame(self, looks_ok):
        order = [self.current] if self.current else []
        if not self.fixed:
            order += [i for i in range(1, len(self.sct.monitors)) if i != self.current]
        for i in order:
            f = self.grab(i)
            if looks_ok(f):
                if i != self.current:
                    log(f"Dota está en el monitor {i}.")
                    self.current = i
                return f
        return None


def looks_like_draft(slots):
    """Barra de la selección: hay casillas vacías o reconocidas donde deben estar."""
    allv = slots["radiant"] + slots["dire"]
    return sum(v != UNKNOWN for v in allv) >= 3


def annotate(frame, tiles, matcher, names):
    slots, info = matcher.read(frame)
    panel = panel_visible(frame, tiles)
    img, cx = frame.copy(), frame.shape[1] // 2
    for team, xs in SLOTS.items():
        for i, dx in enumerate(xs):
            v = slots[team][i]
            color = (0, 220, 0) if v > 0 else (160, 160, 160) if v == EMPTY else (0, 0, 255)
            x = cx + dx
            cv2.rectangle(img, (x - PATCH_W // 2, PATCH_Y), (x + PATCH_W // 2, PATCH_Y + PATCH_H), color, 2)
            text = names.get(v, "vacia" if v == EMPTY else "?")
            cv2.rectangle(img, (x - 60, 122), (x + 60, 152), (0, 0, 0), -1)
            cv2.putText(img, text[:16], (x - 57, 134), cv2.FONT_HERSHEY_SIMPLEX, .4, color, 1, cv2.LINE_AA)
            cv2.putText(img, "%.2f  +%.2f" % info[team][i], (x - 57, 148), cv2.FONT_HERSHEY_SIMPLEX, .35, color, 1, cv2.LINE_AA)
    bans = [h["id"] for h, x, y in tiles if panel and is_banned(frame, x, y)]
    if panel:
        for h, x, y in tiles:
            color = (0, 0, 255) if h["id"] in bans else (0, 200, 200)
            cv2.rectangle(img, (x, y), (x + TILE_W, y + TILE_H), color, 1)
            cv2.putText(img, h["name"][:7], (x + 1, y + 10), cv2.FONT_HERSHEY_SIMPLEX, .32, (255, 255, 255), 1, cv2.LINE_AA)
    return img, slots, bans, panel


def describe(res, names):
    f = lambda ids: ", ".join("?" if v == UNKNOWN else names.get(v, str(v)) for v in ids if v != EMPTY) or "-"
    pos = [("Carry", "Mid", "Offlane", "Support", "Hard support")[r - 1] if r else "?" for r in res.get("roles", [])]
    extra = f" | Posiciones de tu equipo: {', '.join(pos)}" if any(r != "?" for r in pos) else ""
    return f"Radiant: {f(res['radiant'])} | Dire: {f(res['dire'])} | Bans: {f(res['bans'])}{extra}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--server", default="http://localhost:8080", help="dirección de tu servidor (el .bat ya la trae)")
    ap.add_argument("--token", default="")
    ap.add_argument("--interval", type=float, default=0.7)
    ap.add_argument("--monitor", type=int, default=0, help="1, 2...; 0 = buscarlo solo")
    ap.add_argument("--calibrar", action="store_true", help="guarda diagnostico.png de lo que hay en pantalla")
    ap.add_argument("--imagen", help="como --calibrar, pero con una captura guardada")
    a = ap.parse_args()
    server = a.server.rstrip("/")

    heroes = load_heroes()
    if not heroes:
        sys.exit("No hay lista de héroes: revisa la conexión a internet y vuelve a abrir el lector.")
    names, tiles = {h["id"]: h["name"] for h in heroes}, layout(heroes)
    matcher = Matcher(load_portraits(heroes))
    diag = os.path.join(APPDIR, "diagnostico.png")

    if a.imagen or a.calibrar:
        if a.imagen:
            frame = imread(a.imagen)
            if frame is None:
                sys.exit(f"No se pudo abrir {a.imagen}")
            frame = normalize(frame)
        else:
            sc = Screen(a.monitor)
            frame = sc.frame(lambda f: looks_like_draft(matcher.read(f)[0]))
            if frame is None:
                log("No veo la selección de héroes; guardo el monitor principal.")
                frame = sc.grab(a.monitor or 1)
        img, slots, bans, panel = annotate(frame, tiles, matcher, names)
        imwrite(diag, img)
        roles = max((read_roles(frame, t) for t in SLOTS), key=lambda r: sum(map(bool, r)))
        log(describe({**slots, "bans": bans, "roles": roles}, names))
        log("Guardado en", diag)
        return

    log(f"Lector v{VERSION} listo: {len(heroes)} héroes, {len(matcher.tpl)} retratos. Servidor {server}")
    log("Solo mira la pantalla durante la selección de héroes. Para detenerlo, cierra esta ventana.")
    screen, draft, last, sent_at, match, last_frame, warned = Screen(a.monitor), None, None, 0, None, None, False
    offline = False
    while True:
        try:
            st = http(server + "/gsi/state")
            if offline:
                log("Conectado otra vez."); offline = False
        except Exception as e:
            if not offline:
                log("Sin conexión con el servidor:", e); offline = True
            time.sleep(5); continue

        if not (st.get("connected") and st.get("game_state") in SELECTION):
            if draft:
                log("Fin de la selección.", describe(draft.result(), names))
                if last_frame is not None:
                    imwrite(diag, annotate(last_frame, tiles, matcher, names)[0])
                    log("Diagnóstico guardado en", diag)
                draft = last = last_frame = None
            time.sleep(1.5); continue

        if draft is None or st.get("match_id") != match:
            draft, last, match, last_frame, warned = Draft(), None, st.get("match_id"), None, False
            log("Selección de héroes detectada.")
        t0 = time.time()
        frame = screen.frame(lambda f: looks_like_draft(matcher.read(f)[0]))
        if frame is None:
            if not warned:
                log("No veo la barra de la selección. ¿Dota está en 'Ventana sin bordes' y sin otra ventana encima?"); warned = True
            time.sleep(a.interval); continue
        last_frame = frame
        bans = [h["id"] for h, x, y in tiles if is_banned(frame, x, y)] if panel_visible(frame, tiles) else []
        draft.step(matcher.read(frame)[0], bans)
        if st.get("team") in SLOTS:
            draft.add_roles(read_roles(frame, st["team"]))
        learn_own(draft, matcher, frame, st, heroes)
        res = draft.result()
        if res != last or time.time() - sent_at > 5:  # reenvía cada 5 s: así la página sabe que sigue vivo
            try:
                http(server + "/gsi/picks", {"token": a.token, "version": VERSION, "match_id": match, **res})
                if res != last:
                    log(describe(res, names))
                last, sent_at = res, time.time()
            except Exception as e:
                log("No se pudo enviar:", e)
        time.sleep(max(.1, a.interval - (time.time() - t0)))


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
    except Exception as e:
        log("Error:", repr(e))
        raise
