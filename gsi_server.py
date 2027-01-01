#!/usr/bin/env python3
"""Receptor de Dota 2 (Game State Integration) y del lector de pantalla.

POST /gsi        Dota envía tu héroe, tu lado y la fase (Valve no manda nada de los demás).
POST /gsi/picks  lector.py envía los héroes de cada casilla y los bans.
GET  /gsi/state  la página y el lector leen el estado combinado.
POST /gsi/roshan la página o el overlay avisan que murió Roshan (o deshacen ese aviso).
POST /gsi/vista  la página manda lo que debe mostrar overlay.py.
GET  /gsi/history  historial de partidas; POST /gsi/draft, /gsi/result, /gsi/import y
                   /gsi/forget lo completan.
Solo usa la biblioteca estándar de Python.
"""
import argparse, hmac, json, os, re, sqlite3, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

SELECTION = "DOTA_GAMERULES_STATE_HERO_SELECTION"
LOCK = threading.Lock()
STATE, PICKS, VISTA = {}, {}, {}
OVERLAY_NUEVO = 17  # la versión de overlay.py que va con este servidor
RELOJ = {}
ROSHAN = {}  # n: veces que murió; t: cuándo; vence: cuándo se acaba el Aegis. Todo en segundos del reloj de la partida
VISTOS = set()  # eventos de Dota ya contados: llegan repetidos, y deshacer no debe revivirlos
ALIJO = {}   # desde: cuándo empezó a haber algo en el alijo
OVERLAY = [0.0]  # última vez que overlay.py preguntó
PRUEBA = [0.0]  # hasta cuándo el overlay muestra un ejemplo aunque no haya partida
TOKEN = ""
DB = None
DRAFTING = (SELECTION, "DOTA_GAMERULES_STATE_STRATEGY_TIME")
LIVE = "DOTA_GAMERULES_STATE_GAME_IN_PROGRESS"
POST = "DOTA_GAMERULES_STATE_POST_GAME"


class History:
    """Una fila por partida. Se llena sola con lo que manda Dota y el lector; la página agrega
    tus correcciones y el porcentaje que calculó. Solo se escribe cuando algo cambia."""
    COLS = ("t", "team", "own", "started", "win", "kills", "deaths", "assists", "dur", "lector", "web", "p", "od", "mode", "items",
            "gpm", "xpm", "lh", "dn", "hd", "td", "pos")  # rendimiento: hd y td (daño a héroes y a torres) solo los da OpenDota

    def __init__(self, path):
        self.db = sqlite3.connect(path, check_same_thread=False)
        self.db.execute("CREATE TABLE IF NOT EXISTS partidas (id TEXT PRIMARY KEY, t INTEGER, team TEXT, own INTEGER, "
                        "started INTEGER, win INTEGER, kills INTEGER, deaths INTEGER, assists INTEGER, dur INTEGER, "
                        "lector TEXT, web TEXT, p REAL)")
        have = {r[1] for r in self.db.execute("PRAGMA table_info(partidas)")}
        for c, kind in (("od", "TEXT"), ("mode", "INTEGER"), ("items", "TEXT"),
                        *((c, "INTEGER") for c in ("gpm", "xpm", "lh", "dn", "hd", "td", "pos"))):
            if c not in have:
                self.db.execute(f"ALTER TABLE partidas ADD COLUMN {c} {kind}")
        self.db.execute("CREATE TABLE IF NOT EXISTS borradas (id TEXT PRIMARY KEY)")
        self.db.commit()
        self.lock, self.last = threading.Lock(), {}

    def save(self, mid, now, **new):
        new = {k: v for k, v in new.items() if v not in (None, "")}
        with self.lock:
            if self.last.get("id") != mid:
                self.last = {"id": mid}
            if all(self.last.get(k) == v for k, v in new.items()):
                return
            self.last.update(new)
            self.db.execute("INSERT OR IGNORE INTO partidas (id, t) VALUES (?, ?)", (mid, int(now)))
            assert set(new) <= set(self.COLS)
            self.db.execute(f"UPDATE partidas SET {', '.join(k + '=?' for k in new)} WHERE id=?", (*new.values(), mid))
            self.db.commit()

    def set_result(self, mid, win):
        with self.lock:
            self.last = {}
            n = self.db.execute("UPDATE partidas SET win=?, started=1 WHERE id=?", (win, mid)).rowcount
            self.db.commit()
        return n

    def forget(self, mid):
        with self.lock:
            self.last = {}
            self.db.execute("DELETE FROM partidas WHERE id=?", (mid,))
            self.db.execute("INSERT OR IGNORE INTO borradas VALUES (?)", (mid,))
            self.db.commit()

    def load(self, rows):
        """Partidas de OpenDota: crea las que faltan y completa las que Dota ya había registrado."""
        n = 0
        with self.lock:
            self.last = {}
            gone = {r[0] for r in self.db.execute("SELECT id FROM borradas")}
            for r in rows:
                if r["id"] in gone:
                    continue
                n += self.db.execute("INSERT OR IGNORE INTO partidas (id, t) VALUES (?, ?)", (r["id"], r["t"])).rowcount
                keys = [k for k in r if k != "id" and r[k] is not None]
                self.db.execute(f"UPDATE partidas SET started=1, {', '.join(k + '=?' for k in keys)} WHERE id=?",
                                (*(r[k] for k in keys), r["id"]))
            self.db.commit()
        return n

    def list(self, limit=3000):
        with self.lock:
            rows = self.db.execute(f"SELECT id, {', '.join(self.COLS)} FROM partidas WHERE started=1 "
                                   "ORDER BY t DESC LIMIT ?", (limit,)).fetchall()
        out = []
        for r in rows:
            d = dict(zip(("id", *self.COLS), r))
            a, b, od = (json.loads(d.pop(k) or "{}") for k in ("web", "lector", "od"))
            size = lambda x: sum(v > 0 for k in ("radiant", "dire") for v in x.get(k, []))
            best = a if size(a) >= size(b) else b  # manda la página, salvo que estuviera cerrada
            d["items"] = json.loads(d["items"] or "[]")
            d["radiant"], d["dire"] = ([v for v in best.get(k, []) if v > 0] for k in ("radiant", "dire"))
            if od:  # OpenDota sabe con certeza quién jugó
                same = all(sorted(d[k]) == sorted(od[k]) for k in ("radiant", "dire"))
                d["radiant"], d["dire"] = od["radiant"], od["dire"]
            if best is not a or (od and not same):
                d["p"] = None  # ese porcentaje era de un draft incompleto o mal leído
            out.append(d)
        return out


def record(d, s, now):
    """Guarda lo que Dota dice de la partida en curso."""
    m, p = obj(d, "map"), obj(d, "player")
    if not DB or not s["match_id"] or not s["team"] or m.get("customgamename"):
        return
    num = lambda v: v if type(v) is int else None
    new = {}
    if s["game_state"] in (LIVE, POST):
        new.update(team=s["team"], own=s["hero_id"] or None, started=1)
        if m.get("win_team") in ("radiant", "dire"):
            new.update(win=int(m["win_team"] == s["team"]), kills=num(p.get("kills")), deaths=num(p.get("deaths")),
                       assists=num(p.get("assists")), dur=num(m.get("clock_time")), gpm=num(p.get("gpm")), xpm=num(p.get("xpm")),
                       lh=num(p.get("last_hits")), dn=num(p.get("denies")),
                       items=json.dumps(s["items"]) if s["items"] else None)
    if new:
        DB.save(s["match_id"], now, **new)


def obj(d, k):
    v = d.get(k)
    return v if isinstance(v, dict) else {}


def bag(d):
    """Tus items (inventario, mochila y alijo), o None si el .cfg es viejo y no los envía."""
    it = obj(d, "items")
    if not it:
        return None
    names = [obj(it, k).get("name") for k in sorted(it) if k.startswith(("slot", "stash"))]
    return [n[5:] for n in names if isinstance(n, str) and n.startswith("item_")]


def ulti(d):
    """[nombre, segundos que faltan] de tu ulti; None si no la has aprendido o es pasiva; False si el .cfg es viejo."""
    if not isinstance(d.get("abilities"), dict):
        return False
    for k in sorted(d["abilities"]):
        a = obj(d["abilities"], k)
        if a.get("ultimate") is True and a.get("passive") is not True and type(a.get("level")) is int and a["level"] > 0 \
                and isinstance(a.get("name"), str) and re.fullmatch(r"[a-z0-9_]{1,80}", a["name"]):
            cd = a.get("cooldown")
            return [a["name"], max(0, round(cd)) if type(cd) in (int, float) else 0]
    return None



NOMBRE = re.compile(r"[a-z0-9_]{1,80}")
entero = lambda v: v if type(v) is int and v >= 0 else None
segundos = lambda v: max(0, round(v)) if type(v) in (int, float) else 0


def ulti_ok(d):
    """Si Dota dice que tu ulti se puede lanzar ya (aprendida, sin recarga y con maná). None si no lo dice."""
    for a in obj(d, "abilities").values():
        if isinstance(a, dict) and a.get("ultimate") is True and a.get("passive") is not True and type(a.get("can_cast")) is bool:
            return a["can_cast"]
    return None


def habilidades(d):
    """[[nombre, nivel, es la ulti], ...] de lo que ya subiste, o None si el .cfg es viejo."""
    if not isinstance(d.get("abilities"), dict):
        return None
    l = [obj(d["abilities"], k) for k in sorted(d["abilities"])[:40]]
    return [[a["name"], a["level"], a.get("ultimate") is True] for a in l
            if isinstance(a.get("name"), str) and NOMBRE.fullmatch(a["name"]) and type(a.get("level")) is int and 0 < a["level"] < 10]


def poderes(d):
    """Los nombres de tus poderes, aprendidos o no, en el orden de Dota."""
    a = obj(d, "abilities")
    l = [obj(a, k).get("name") for k in sorted(a, key=lambda k: (len(k), k))[:12]]
    return [n for n in l if isinstance(n, str) and NOMBRE.fullmatch(n)]


def talentos(h):
    """Cuántos talentos llevas, o None si no lo dice."""
    l = [h[f"talent_{i}"] for i in range(1, 9) if type(h.get(f"talent_{i}")) is bool]
    return sum(l) if l else None


def alijo(d):
    """Lo que tienes en el alijo de la base, o None si el .cfg es viejo."""
    it = obj(d, "items")
    l = [obj(it, k).get("name") for k in sorted(it) if k.startswith("stash")]
    return [n[5:] for n in l if isinstance(n, str) and n.startswith("item_") and NOMBRE.fullmatch(n[5:])] if it else None


def varita(d):
    """Cargas de la vara o varita que llevas puesta y lista para usar; 0 si no hay."""
    for i in range(6):
        a = obj(obj(d, "items"), f"slot{i}")
        if a.get("name") in ("item_magic_stick", "item_magic_wand") and not segundos(a.get("cooldown")):
            n = entero(a.get("charges"))
            return (entero(a.get("item_charges")) if n is None else n) or 0
    return 0


# --- Roshan (parche 7.42): reaparece entre 8 y 11 minutos después; cada muerte quita un minuto, hasta 5 a 8 ---
def ventana(n):
    lo = max(5, 9 - n) * 60
    return lo, lo + 180


def roshan_muere(t, de_dota=False):
    """Apunta una muerte. Dos avisos seguidos son la misma; si uno viene de Dota, esa hora es la buena."""
    if ROSHAN and abs(t - ROSHAN["t"]) < 240:
        if de_dota and not ROSHAN["dota"]:
            ROSHAN.update(t=t, vence=t + 300, dota=True)
        return
    antes = dict(ROSHAN)  # con su propio «antes»: se puede deshacer más de una
    ROSHAN.update(n=ROSHAN.get("n", 0) + 1, t=t, vence=t + 300, dota=de_dota, antes=antes)


def eventos(d, clock):
    """Si Dota cuenta que murió Roshan o que alguien tomó el Aegis, no hace falta avisarlo a mano."""
    ev, juego = d.get("events"), obj(d, "map").get("game_time")
    ev = list(ev.values()) if isinstance(ev, dict) else ev
    if not isinstance(ev, list) or type(juego) is not int or clock is None:
        return
    ev = [e for e in ev if isinstance(e, dict) and type(e.get("game_time")) is int and e["game_time"] <= juego]
    for e in sorted(ev, key=lambda e: e["game_time"]):
        t, que = e["game_time"] - juego + clock, e.get("event_type")
        if que not in ("roshan_killed", "aegis_picked_up", "aegis_denied") or (que, e["game_time"]) in VISTOS:
            continue
        if que == "roshan_killed":
            if not ROSHAN or t > ROSHAN["t"] - 240:  # los de antes ya se contaron
                roshan_muere(t, True)
        elif ROSHAN and t > ROSHAN["t"] - 240:  # marcada a mano, la muerte puede quedar unos segundos tarde
            ROSHAN["vence"] = t + 300 if que == "aegis_picked_up" else None  # los cinco minutos corren desde que se toma
        else:
            continue  # el Aegis de una muerte que aún no se conoce: se mira otra vez cuando se repita
        VISTOS.add((que, e["game_time"]))


def on_roshan(d, now):
    with LOCK:
        c = STATE.get("clock")
        if STATE.get("game_state") != LIVE or c is None or now - STATE["t"] > 45 or d.get("match_id") != STATE.get("match_id"):
            return 400
        if d.get("que") == "deshacer":
            antes = ROSHAN.get("antes") or {}
            ROSHAN.clear()
            ROSHAN.update(antes)
        elif d.get("que") == "murio":
            roshan_muere(round(now + RELOJ["d"]) if RELOJ and now - STATE["t"] < 15 else c)
        else:
            return 400
    return 200


def recargas(d):
    """[[item, segundos que faltan], ...] de los items activos que llevas puestos."""
    out = []
    for i in range(6):
        a = obj(obj(d, "items"), f"slot{i}")
        n = a.get("name")
        if isinstance(n, str) and n.startswith("item_") and NOMBRE.fullmatch(n[5:]) and type(a.get("cooldown")) in (int, float):
            out.append([n[5:], segundos(a["cooldown"])])
    return out


def tp(d):
    """Cuántos TP llevas en su casilla, o None si no lo dice."""
    a = obj(obj(d, "items"), "teleport0")
    if not a:
        return None
    n = a.get("charges", a.get("item_charges"))
    return 0 if a.get("name") in (None, "", "empty") else n if type(n) is int else 1  # sin cargas: botas de viaje


def compact(d):
    m, p, h = obj(d, "map"), obj(d, "player"), obj(d, "hero")
    name, hid, team = h.get("name"), h.get("id"), p.get("team_name")
    match = str(m.get("matchid") or "")
    return {
        "game_state": str(m.get("game_state") or ""),
        "match_id": match if match != "0" else "",
        "team": team if team in ("radiant", "dire") else "",
        "hero_name": name if isinstance(name, str) and name.startswith("npc_dota_hero_") else "",
        "hero_id": hid if type(hid) is int and hid > 0 else 0,
        "player": str(p.get("name") or ""),
        "slot": p["team_slot"] % 5 if type(p.get("team_slot")) is int and p["team_slot"] >= 0 else None,
        "gold": p["gold"] if type(p.get("gold")) is int else None,
        "items": bag(d),
        "level": h["level"] if type(h.get("level")) is int else None,
        "clock": m["clock_time"] if type(m.get("clock_time")) is int else None,
        "paused": m.get("paused") is True,
        "ulti": ulti(d),
        "habs": habilidades(d),
        "poderes": poderes(d),
        "tals": talentos(h),
        "recargas": recargas(d),
        "alijo": alijo(d),
        "varita": varita(d),
        "tp": tp(d),
        "ulti_ok": ulti_ok(d),
        "vida": entero(h.get("health_percent")),
        "mana": entero(h.get("mana_percent")),
        "muertes": entero(p.get("deaths")),
        "inseguro": entero(p.get("gold_unreliable")),  # el oro que se puede perder al morir
        "vivo": h.get("alive") is not False,
        "wards": segundos(m["ward_purchase_cooldown"]) if type(m.get("ward_purchase_cooldown")) in (int, float) else None,
        "buyback": h["buyback_cost"] if type(h.get("buyback_cost")) is int else None,
        "buyback_cd": h["buyback_cooldown"] if type(h.get("buyback_cooldown")) is int else 0,
    }


def ids(v, size, low=1):
    return [x for x in v if type(x) is int and low <= x < 1000][:size] if isinstance(v, list) else []


def sincroniza(s, now):
    """Dota manda el reloj en segundos enteros y con algo de retraso. El dato que llega más adelantado es el que
    acaba de cambiar de segundo, así que ese marca la hora real; los demás no la atrasan."""
    if s["clock"] is None or s["paused"]:
        RELOJ.clear()
        return
    d, mid = s["clock"] - now, s["match_id"]
    if RELOJ.get("id") == mid and abs(d - RELOJ["d"]) < 1.7:
        d = max(d, RELOJ["d"] - .03 * min(10, max(0, now - RELOJ["t"])))  # cede de a poco, por si el juego va más lento
    RELOJ.update(id=mid, d=d, t=now)


def on_game(d, now):
    s = compact(d)
    with LOCK:
        new_match = s["match_id"] and s["match_id"] != STATE.get("match_id")
        if new_match or (s["game_state"] == SELECTION and STATE.get("game_state") != SELECTION):
            PICKS.clear()
            VISTA.clear()
            ROSHAN.clear()
            VISTOS.clear()
            ALIJO.clear()
        STATE.clear()
        STATE.update(s, t=now)
        sincroniza(s, now)
        if s["game_state"] == LIVE:
            eventos(d, s["clock"])
        if not s["alijo"] or s["clock"] is None:
            ALIJO.clear()
        elif s["clock"] < ALIJO.setdefault("desde", s["clock"]):
            ALIJO["desde"] = s["clock"]
    record(d, s, now)


def on_picks(d, now):
    with LOCK:
        PICKS.clear()
        # -1 = hay un héroe pero no se reconoció; 0 = casilla vacía
        PICKS.update(radiant=ids(d.get("radiant"), 5, -1), dire=ids(d.get("dire"), 5, -1), bans=ids(d.get("bans"), 30),
                     roles=[r if r <= 5 else 0 for r in ids(d.get("roles"), 5, 0)],
                     version=d.get("version") if type(d.get("version")) is int else 1, t=now)
        mid = STATE.get("match_id")
        slots = {k: PICKS[k] for k in ("radiant", "dire")}
        seen = STATE.get("game_state") in DRAFTING and str(d.get("match_id") or "") == mid
    if DB and mid and seen and any(v > 0 for v in slots["radiant"] + slots["dire"]):
        DB.save(mid, now, lector=json.dumps(slots))


MODES = {1, 2, 3, 4, 5, 16, 22, 23}  # con draft de verdad: ni eventos, ni arcade, ni Ability Draft


def from_opendota(m):
    """Una fila de /players/{id}/matches, o None si no sirve."""
    if not isinstance(m, dict):
        return None
    mid, t, slot, hero = m.get("match_id"), m.get("start_time"), m.get("player_slot"), m.get("hero_id")
    if not (type(mid) is int and type(t) is int and type(slot) is int and type(m.get("radiant_win")) is bool) \
            or m.get("game_mode") not in MODES:
        return None
    num = lambda k: m[k] if type(m.get(k)) is int else None
    side = {"radiant": [], "dire": []}
    for k, p in obj(m, "heroes").items():
        if k.isdigit() and isinstance(p, dict) and type(p.get("hero_id")) is int and p["hero_id"] > 0:
            side["radiant" if int(k) < 128 else "dire"].append(p["hero_id"])
            if int(k) == slot and not hero:
                hero = p["hero_id"]
    return {"id": str(mid), "t": t, "team": "radiant" if slot < 128 else "dire", "own": hero if type(hero) is int and hero > 0 else None,
            "win": int(m["radiant_win"] == (slot < 128)), "kills": num("kills"), "deaths": num("deaths"), "assists": num("assists"),
            "dur": num("duration"), "mode": m["game_mode"],
            "gpm": num("gold_per_min"), "xpm": num("xp_per_min"), "lh": num("last_hits"), "dn": num("denies"),
            "hd": num("hero_damage"), "td": num("tower_damage"),
            "od": json.dumps(side) if len(side["radiant"]) == len(side["dire"]) == 5 else None}


def on_vista(d, now):
    """Resumen para el overlay. Se guarda solo lo esperado y con largo limitado."""
    if d.get("prueba") is True:
        PRUEBA[0] = now + 12
        return 200
    txt = lambda v: v[:48] if isinstance(v, str) else ""
    num = lambda v, top: v if type(v) is int and 0 <= v <= top else None
    pair = lambda v: v if isinstance(v, list) and len(v) == 2 else ["", ""]
    ico = lambda v: v if isinstance(v, str) and re.fullmatch(r"(heroes|items|abilities)/[a-z0-9_]{1,80}", v) else ""
    fila = lambda r: [txt(r[0]), r[1][:80] if isinstance(r[1], str) else "", ico(r[2])] if isinstance(r, list) and len(r) == 3 and txt(r[0]) else None
    filas = lambda v, n: [f for f in map(fila, v[:n]) if f] if isinstance(v, list) else []
    td = obj(d, "tienda")
    grupos = [g for g in td["contra"][:3] if isinstance(g, dict)] if isinstance(td.get("contra"), list) else []
    panel = {"sug": filas(td.get("sug"), 4), "contra": [{"t": txt(g.get("t")), "h": [i for i in map(ico, g["h"][:3]) if i] if isinstance(g.get("h"), list) else [],
                                                       "its": filas(g.get("its"), 2)} for g in grupos]}
    icos = d["icos"] if isinstance(d.get("icos"), list) else []
    rows = [(txt(a), txt(b), ico(icos[i]) if i < len(icos) else "") for i, (a, b) in enumerate(map(pair, d["rows"][:4]))] if isinstance(d.get("rows"), list) else []
    name, left = pair(d.get("item"))
    tip = fila(d.get("tip"))
    with LOCK:
        if str(d.get("match_id") or "") != STATE.get("match_id", ""):
            return 400  # de otra partida
        VISTA.clear()
        VISTA.update(pct=num(d.get("pct"), 100), title=txt(d.get("title")), rows=[r[:2] for r in rows if r[0]],
                     icos=[r[2] for r in rows if r[0]],  # aparte: un overlay viejo espera filas de dos
                     item=[txt(name), num(left, 99999)] if txt(name) and num(left, 99999) is not None else None,
                     tienda=panel if panel["sug"] or panel["contra"] else None,
                     item_ico=ico(d.get("item_ico")), tip=tip,
                     voz="toca" if d.get("voz") == "toca" else "",
                     flecha=d.get("flecha") is True, arte=d.get("arte") is not False,
                     sube=txt(d.get("sube")), sube_ico=ico(d.get("sube_ico")), nivel=num(d.get("nivel"), 30),
                     recarga=[x for x in d["recarga"][:6] if isinstance(x, str) and NOMBRE.fullmatch(x)] if isinstance(d.get("recarga"), list) else [],
                     avisos=[txt(x) for x in d["avisos"][:40]] if isinstance(d.get("avisos"), list) else [], t=now)
    return 200


def on_web(path, d, now):
    """Lo que manda la página. Devuelve el código HTTP."""
    if path == "/gsi/vista":
        return on_vista(d, now)
    if path == "/gsi/roshan":
        return on_roshan(d, now)
    if path == "/gsi/import":
        if not DB or not isinstance(d.get("matches"), list):
            return 400
        DB.load([r for r in map(from_opendota, d["matches"][:3000]) if r])
        return 200
    mid = d.get("match_id")
    if not DB or not isinstance(mid, str) or not mid.isdigit() or len(mid) > 20:
        return 400
    if path == "/gsi/forget":
        DB.forget(mid)
    elif path == "/gsi/result":
        if type(d.get("win")) is not bool:
            return 400
        return 200 if DB.set_result(mid, int(d["win"])) else 404
    else:
        if d.get("team") not in ("radiant", "dire"):
            return 400
        p = d.get("p")
        DB.save(mid, now, team=d["team"], own=(ids([d.get("own")], 1) or [None])[0],
                pos=d.get("pos") if type(d.get("pos")) is int and 1 <= d["pos"] <= 5 else None,
                web=json.dumps({k: ids(d.get(k), 5) for k in ("radiant", "dire")}),
                p=round(float(p), 4) if type(p) in (int, float) and 0 < p < 1 else None)
    return 200


def snapshot(now):
    with LOCK:
        s, p, v, r, ro, al = dict(STATE), dict(PICKS), dict(VISTA), dict(RELOJ), dict(ROSHAN), dict(ALIJO)
    out = {"connected": False}
    if s:
        age = now - s.pop("t")
        out = {**s, "age": round(age, 1), "connected": age < 45}  # Dota manda señal cada 10-30 s
        if r and age < 15:
            out["hora"] = round(now + r["d"], 2)  # el reloj del juego en este instante
        if ro and out["game_state"] == LIVE:
            lo, hi = ventana(ro["n"])
            out["roshan"] = {"n": ro["n"], "desde": ro["t"] + lo, "hasta": ro["t"] + hi, "vence": ro["vence"]}
        out["alijo_s"] = out["clock"] - al["desde"] if al and out.get("clock") is not None else 0
    if p and now - p["t"] < 600:
        age = round(now - p.pop("t"), 1)
        out["picks"] = {**p, "age": age}
    if v:
        out["vista"] = {**v, "age": round(now - v.pop("t"), 1)}
        out["vista"].pop("t")
    out["prueba"] = max(0, round(PRUEBA[0] - now, 1))
    out["overlay"], out["overlay_v"] = now - OVERLAY[0] < 10, OVERLAY_NUEVO
    return out


class Handler(BaseHTTPRequestHandler):
    timeout = 15

    def reply(self, code, body):
        b = json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_POST(self):
        path = self.path.split("?")[0].rstrip("/")
        web = path in ("/gsi/draft", "/gsi/result", "/gsi/forget", "/gsi/import", "/gsi/vista", "/gsi/roshan")
        if path not in ("/gsi", "/gsi/picks") and not web:
            return self.reply(404, {"error": "ruta"})
        try:
            n = int(self.headers.get("Content-Length") or 0)
            if not 0 < n <= 2_000_000:
                return self.reply(413, {"error": "tamaño"})
            d = json.loads(self.rfile.read(n))
            if not isinstance(d, dict):
                raise ValueError
        except ValueError:
            return self.reply(400, {"error": "json"})
        if web:
            if "application/json" not in (self.headers.get("Content-Type") or ""):  # así otra web no puede escribir aquí
                return self.reply(415, {"error": "tipo"})
            code = on_web(path, d, time.time())
            return self.reply(code, {"ok": code == 200})
        token = d.get("token") if path == "/gsi/picks" else obj(d, "auth").get("token")
        if TOKEN and not hmac.compare_digest(str(token or "").encode(), TOKEN.encode()):
            return self.reply(403, {"error": "token"})
        (on_picks if path == "/gsi/picks" else on_game)(d, time.time())
        self.reply(200, {"ok": True})

    def do_GET(self):
        path = self.path.split("?")[0].rstrip("/")
        if path == "/gsi/history":
            return self.reply(200, DB.list() if DB else [])
        if path != "/gsi/state":
            return self.reply(404, {"error": "ruta"})
        if "overlay=1" in self.path:
            OVERLAY[0] = time.time()
        self.reply(200, snapshot(time.time()))

    def log_message(self, *a):
        pass


def backup(src, folder, keep=14):
    """Copia consistente del historial, aunque el receptor lo esté usando."""
    if not os.path.exists(src):
        return
    os.makedirs(folder, exist_ok=True)
    dst = os.path.join(folder, time.strftime("historial-%Y-%m-%d.db"))
    a, b = sqlite3.connect(src), sqlite3.connect(dst + ".tmp")
    a.backup(b)
    a.close(); b.close()
    os.replace(dst + ".tmp", dst)
    for old in sorted(f for f in os.listdir(folder) if f.startswith("historial-") and f.endswith(".db"))[:-keep]:
        os.remove(os.path.join(folder, old))
    print("Copia del historial:", dst)


def main():
    global TOKEN, DB
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=3001)
    ap.add_argument("--token-file", default="")
    ap.add_argument("--db", default="", help="archivo del historial de partidas")
    ap.add_argument("--respaldar", metavar="CARPETA", help="copia --db a esa carpeta y termina")
    a = ap.parse_args()
    if a.respaldar:
        return backup(a.db, a.respaldar)
    if a.db:
        DB = History(a.db)
    if a.token_file:
        with open(a.token_file) as f:
            TOKEN = f.read().strip()
    print(f"Receptor en http://{a.host}:{a.port}/gsi (token: {'sí' if TOKEN else 'no'})", flush=True)
    ThreadingHTTPServer((a.host, a.port), Handler).serve_forever()


if __name__ == "__main__":
    main()
