"""Lógica del lector (con imágenes sintéticas) y del receptor."""
import json, os, sys, time
import numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import gsi_server as G
import lector as L
import overlay as O

rng = np.random.default_rng(1)


def portrait():
    small = rng.integers(0, 255, (9, 16, 3), dtype=np.uint8)
    return L.cv2.resize(small, (256, 144), interpolation=L.cv2.INTER_CUBIC)


def frame(slots, P):
    f = np.full((1080, 1920, 3), (58, 48, 40), np.uint8)
    for team, vals in slots.items():
        for v, dx in zip(vals, L.SLOTS[team]):
            if v:
                x = 960 + dx
                f[4:74, x - 62:x + 62] = L.cv2.resize(P[v], (124, 70), interpolation=L.cv2.INTER_AREA)
    return f


def test_reconoce_y_no_inventa():
    P = {i: portrait() for i in range(1, 31)}
    m = L.Matcher({i: [P[i]] for i in range(1, 30)})  # el 30 es una skin que no conoce
    s = {"radiant": [5, 0, 9, 30, 0], "dire": [1, 2, 3, 4, 6]}
    got, _ = m.read(frame(s, P))
    assert got == {"radiant": [5, 0, 9, L.UNKNOWN, 0], "dire": s["dire"]}
    for size in ((2560, 1440), (1280, 720)):
        big = L.cv2.resize(frame(s, P), size, interpolation=L.cv2.INTER_AREA)
        assert m.read(L.normalize(big))[0] == got


def test_draft():
    d, e = L.Draft(), [0] * 5
    s = lambda r, x=e: {"radiant": r, "dire": x}
    d.step(s(e), [40, 41]); d.step(s(e), [40, 41])
    assert d.result()["bans"] == [40, 41]
    d.step(s([7, 0, 0, 0, 0]), [40, 41, 7])
    assert d.result()["radiant"][0] == 0              # una sola captura no basta
    d.step(s([7, 0, 0, 0, 0]), [40, 41, 7])
    assert d.result() == {"radiant": [7, 0, 0, 0, 0], "dire": e, "bans": [40, 41], "roles": e}  # un pick no es un ban
    for _ in range(3):
        d.step(s([-1, 0, 0, 0, 0]), [])
    assert d.result()["radiant"][0] == 7              # una animación no borra el pick
    for _ in range(2):
        d.step(s([8, 0, 0, 0, 0]), [])
    assert d.result()["radiant"][0] == 8              # pero sí se corrige


def test_receptor():
    sel = lambda m, st=G.SELECTION: {"map": {"game_state": st, "matchid": m}, "player": {"team_name": "dire"}, "hero": {"id": -1}}
    G.on_game(sel("1"), 100)
    G.on_picks({"radiant": [1, 0, -1, True, "x", 5000], "dire": None, "bans": [9], "version": 2}, 101)
    s = G.snapshot(102)
    assert s["connected"] and s["team"] == "dire" and s["hero_id"] == 0
    assert s["picks"] == {"radiant": [1, 0, -1], "dire": [], "bans": [9], "roles": [], "version": 2, "age": 1}
    G.on_game(sel("1", "DOTA_GAMERULES_STATE_STRATEGY_TIME"), 103)
    assert "picks" in G.snapshot(104)
    G.on_game(sel("2"), 105)                          # partida nueva: se olvida la anterior
    assert "picks" not in G.snapshot(106)
    assert not G.snapshot(200)["connected"]
    G.on_game({"map": None, "player": 3, "hero": []}, 201)  # datos raros no lo tumban


def test_historial(tmp_path):
    f = str(tmp_path / "h.db")
    G.DB = G.History(f)
    LV, PO, ST = G.LIVE, G.POST, G.DRAFTING[1]
    def gsi(st, now, m="77", team="dire", hero=0, **mp):
        G.on_game({"map": {"game_state": st, "matchid": m, **mp}, "player": {"team_name": team, "kills": 5, "deaths": 0, "assists": 9},
                   "hero": {"id": hero}}, now)
    pk = lambda r, d, now, m="77": G.on_picks({"match_id": m, "version": 2, "radiant": r, "dire": d, "bans": []}, now)
    R, D = [1, 2, 3, 4, 5], [6, 7, 8, 9, 10]
    gsi(G.SELECTION, 1); pk(R, [6, 0, 0, 0, 0], 2)
    assert G.DB.list() == []                                   # un draft que no llegó a partida no cuenta
    assert G.on_web("/gsi/draft", {"match_id": "77", "team": "dire", "own": 6, "radiant": R, "dire": D[:4], "p": None}, 3) == 200
    gsi(ST, 4, hero=6); pk(R, [6, 7, 8, -1, 10], 5)
    assert G.on_web("/gsi/draft", {"match_id": "77", "team": "dire", "own": 6, "radiant": R, "dire": D, "p": .561}, 6) == 200
    gsi(LV, 7, hero=6); pk([], [], 8)                          # fuera de la selección ya no se toca el draft
    g = G.DB.list()[0]
    assert (g["dire"], g["radiant"], g["p"], g["win"], g["own"]) == (D, R, .561, None, 6)
    gsi(PO, 9, hero=6, win_team="dire", clock_time=2400)
    g = G.DB.list()[0]
    assert (g["win"], g["kills"], g["deaths"], g["assists"], g["dur"]) == (1, 5, 0, 9, 2400)
    # página cerrada: vale lo que vio el lector, sin porcentaje
    gsi(G.SELECTION, 10, "78", "radiant"); G.on_web("/gsi/draft", {"match_id": "78", "team": "radiant", "radiant": [1], "dire": []}, 10)
    pk(R, D, 11, "78"); gsi(LV, 12, "78", "radiant", 1)
    g = G.DB.list()[0]
    assert (g["id"], g["dire"], g["p"], g["win"]) == ("78", D, None, None)
    assert G.on_web("/gsi/result", {"match_id": "78", "win": False}, 13) == 200 and G.DB.list()[0]["win"] == 0
    gsi(LV, 14, "0", hero=3); gsi(LV, 14, "80", hero=3, customgamename="x"); gsi(LV, 14, "81", team="spectator")
    assert len(G.DB.list()) == 2                               # ni Demo Hero, ni arcade, ni espectador
    for bad in ({"match_id": 5}, {"match_id": "a'"}, {"match_id": "78"}, {"match_id": "78", "win": 1}):
        assert G.on_web("/gsi/result", bad, 15) == 400
    G.on_web("/gsi/forget", {"match_id": "78"}, 16)
    G.DB = G.History(f)                                        # sobrevive a un reinicio
    assert [g["id"] for g in G.DB.list()] == ["77"]
    # OpenDota: crea, completa, respeta lo borrado y descarta eventos y basura
    he = lambda r, d: {**{str(i): {"hero_id": h} for i, h in enumerate(r)}, **{str(128 + i): {"hero_id": h} for i, h in enumerate(d)}}
    od = lambda i, **k: {"match_id": i, "start_time": 1000 + i, "player_slot": 129, "radiant_win": False, "hero_id": 7, "game_mode": 22,
                         "duration": 2000, "kills": 1, "deaths": 2, "assists": 3, "heroes": he(R, D), **k}
    rows = [od(77, hero_id=6), od(78), od(90), od(91, game_mode=19), od(92, heroes=None), od(93, radiant_win=None), "x", None]
    for _ in range(2):
        assert G.on_web("/gsi/import", {"matches": rows}, 20) == 200
    g = {x["id"]: x for x in G.DB.list()}
    assert set(g) == {"77", "90", "92"}
    assert g["77"]["p"] == .561 and g["90"]["p"] is None and g["90"]["win"] == 1 and g["90"]["own"] == 7 and g["92"]["radiant"] == []
    G.on_web("/gsi/import", {"matches": [od(77, heroes=he(R, [6, 7, 8, 9, 11]))]}, 21)
    assert next(x for x in G.DB.list() if x["id"] == "77")["p"] is None  # el draft real era otro: el porcentaje no vale
    G.DB = None


def test_posiciones():
    f = np.full((1080, 1920, 3), (62, 52, 44), np.uint8)
    want = [4, 1, 5, 0, 2]
    for dx, r in zip(L.SLOTS["radiant"], want):
        if r:
            t = L.ROLE_TPL[r]
            x = 960 + dx - t.shape[1] // 2
            f[107:107 + t.shape[0], x:x + t.shape[1]] = t[..., None]
    assert L.read_roles(f, "radiant") == want and L.read_roles(f, "dire") == [0] * 5
    d = L.Draft()
    for r in ([0] * 5, want, [0, 1, 0, 0, 0]):
        d.add_roles(r)
    assert d.result()["roles"] == want


def test_oro_items_y_copia(tmp_path):
    f = str(tmp_path / "h.db")
    G.DB = G.History(f)
    base = {"map": {"game_state": G.LIVE, "matchid": "5"}, "player": {"team_name": "dire", "team_slot": 3, "gold": 1200}, "hero": {"id": 14}}
    G.on_game(base, 1)
    s = G.snapshot(2)
    assert (s["slot"], s["gold"], s["items"]) == (3, 1200, None)      # .cfg viejo: sin items
    it = {"slot0": {"name": "item_blink"}, "slot1": {"name": "empty"}, "stash0": {"name": "item_ogre_axe"},
          "teleport0": {"name": "item_tpscroll"}, "neutral0": {"name": "item_x"}, "slot2": None}
    G.on_game({**base, "items": it}, 3)
    assert G.snapshot(4)["items"] == ["blink", "ogre_axe"]
    G.on_game({**base, "items": it, "map": {"game_state": G.POST, "matchid": "5", "win_team": "radiant"}}, 5)
    assert G.DB.list()[0]["items"] == ["blink", "ogre_axe"] and G.DB.list()[0]["win"] == 0
    d = tmp_path / "copias"
    d.mkdir()
    for i in range(10, 28):
        (d / f"historial-2020-01-{i}.db").write_bytes(b"")
    G.backup(f, str(d))                                               # con el receptor abierto
    files = sorted(x.name for x in d.iterdir())
    assert len(files) == 14 and files[0] == "historial-2020-01-15.db"
    assert [x["id"] for x in G.History(str(d / files[-1])).list()] == ["5"]
    G.backup(str(tmp_path / "nohay.db"), str(d))
    G.DB = None


def test_reloj_y_rendimiento(tmp_path):
    f = str(tmp_path / "h.db")
    old = G.sqlite3.connect(f)                                        # historial de una versión anterior
    old.execute("CREATE TABLE partidas (id TEXT PRIMARY KEY, t INTEGER, team TEXT, own INTEGER, started INTEGER, win INTEGER, "
                "kills INTEGER, deaths INTEGER, assists INTEGER, dur INTEGER, lector TEXT, web TEXT, p REAL)")
    old.execute("INSERT INTO partidas (id, t, team, started) VALUES ('1', 1, 'dire', 1)")
    old.commit(); old.close()
    G.DB = G.History(f)
    assert G.DB.list()[0]["gpm"] is None
    pl = {"team_name": "dire", "gold": 900, "kills": 2, "deaths": 6, "assists": 14, "gpm": 310, "xpm": 520, "last_hits": 40, "denies": 3}
    G.on_game({"map": {"game_state": G.LIVE, "matchid": "5", "clock_time": 1510, "paused": True}, "player": pl,
               "hero": {"id": 26, "buyback_cost": 1250, "buyback_cooldown": 0}}, 1)
    s = G.snapshot(2)
    assert (s["clock"], s["paused"], s["buyback"], s["buyback_cd"]) == (1510, True, 1250, 0)
    G.on_game({"map": {"game_state": G.LIVE, "matchid": "5", "clock_time": "x"}, "player": pl, "hero": {"id": 26, "buyback_cost": None}}, 3)
    s = G.snapshot(4)
    assert (s["clock"], s["paused"], s["buyback"], s["buyback_cd"]) == (None, False, None, 0)
    G.on_web("/gsi/draft", {"match_id": "5", "team": "dire", "own": 26, "pos": 5, "radiant": [], "dire": [26]}, 5)
    G.on_web("/gsi/draft", {"match_id": "5", "team": "dire", "own": 26, "pos": 0, "radiant": [1], "dire": [26]}, 5)  # 0 no borra la posición
    G.on_game({"map": {"game_state": G.POST, "matchid": "5", "clock_time": 2400, "win_team": "dire"}, "player": pl, "hero": {"id": 26}}, 6)
    g = next(x for x in G.DB.list() if x["id"] == "5")
    assert [g[k] for k in ("gpm", "xpm", "lh", "dn", "hd", "td", "pos", "win")] == [310, 520, 40, 3, None, None, 5, 1]
    G.on_web("/gsi/import", {"matches": [{"match_id": 5, "start_time": 9, "player_slot": 130, "radiant_win": False, "hero_id": 26, "game_mode": 22,
             "duration": 2410, "gold_per_min": 312, "hero_damage": 9000, "tower_damage": 100}]}, 7)
    g = next(x for x in G.DB.list() if x["id"] == "5")
    assert [g[k] for k in ("gpm", "xpm", "hd", "td", "pos", "dur")] == [312, 520, 9000, 100, 5, 2410]
    G.DB = None


def test_overlay():
    G.STATE.clear(); G.PICKS.clear(); G.VISTA.clear()
    base = lambda st, **m: {"map": {"game_state": st, "matchid": "9", **m}, "player": {"team_name": "dire", "gold": 700}, "hero": {"id": 2, "buyback_cost": 1500}}
    G.on_game(base(G.SELECTION), 100)
    assert O.lineas(G.snapshot(101))[0][0].startswith("Abre la página")
    v = {"match_id": "9", "pct": 54, "title": "Qué pickear, offlane", "rows": [["Axe", "+3.1"], ["x" * 500, 5], 7, ["", "a"]], "icos": ["heroes/axe", "../../x", 3], "item": None, "avisos": ["poder", "sab"]}
    assert G.on_web("/gsi/vista", v, 101) == 200
    assert G.on_web("/gsi/vista", {**v, "match_id": "8"}, 101) == 400          # de otra partida
    ls = O.lineas(G.snapshot(102))
    assert ls[0][:2] == ("Prob. de ganar", "54%") and ls[1][:2] == ("Qué pickear, offlane", None) and ls[2] == ("Axe", "+3.1", O.OK, "heroes/axe")
    assert ls[3][:2] == ("x" * 48, "") and ls[3][3] == "" and len(ls) == 4
    assert len(O.lineas(G.snapshot(102), 40)) == 1                             # la página se cerró
    G.on_web("/gsi/vista", {**v, "item": ["Black King Bar", 1150], "item_ico": "items/black_king_bar"}, 103)
    G.on_game(base(G.LIVE, clock_time=342), 103)
    assert O.lineas(G.snapshot(103)) == [("Runa de poder", "0:18", O.WARN, "poder"), ("Sabiduría", "1:18", O.INK, "sab"), ("Runas de oro", "2:18", O.INK, "oro"),
                                          ("Black King Bar", "Faltan 1.150", O.INK, "items/black_king_bar")]
    G.on_game(base(G.LIVE, clock_time=1300), 104)
    assert ("Recompra", "Faltan 800", O.WARN, "rec") in O.lineas(G.snapshot(104))
    G.on_game(base(G.SELECTION) | {"map": {"game_state": G.SELECTION, "matchid": "10"}}, 105)
    assert "vista" not in G.snapshot(106) and O.lineas(G.snapshot(300)) == []
    G.on_web("/gsi/vista", {**v, "match_id": "10"}, 105)                        # un overlay viejo espera pares
    s = G.snapshot(106)
    assert all(len(r) == 2 for r in s["vista"]["rows"]) and s["overlay_v"] == O.VERSION
    assert O.lineas({**s, "overlay_v": 99})[0][0] == "Descarga el overlay nuevo"
    G.VISTA.clear()
    for bad in ({}, {"match_id": "10", "rows": 5, "item": "x", "pct": "a", "avisos": 3}):
        G.on_web("/gsi/vista", bad, 107); O.lineas(G.snapshot(108))
    html = open(os.path.join(os.path.dirname(__file__), "..", "web", "js", "partida.js"), encoding="utf-8").read()
    for k, _, first, every, last in O.AVISOS:                                   # mismos tiempos que la página
        row = next(x for x in html.splitlines() if x.strip().startswith(f"['{k}',"))
        assert f",{first},{every}," in row and (k in O.RUNAS or f",{last}," in row)


def test_iconos_del_overlay(tmp_path):
    import cv2, numpy as np
    png = cv2.imencode(".png", np.full((144, 256, 4), 200, np.uint8))[1].tobytes()
    pedidos = []
    def bajar(k):
        pedidos.append(k)
        if k == "heroes/caido":
            raise OSError("sin internet")
        return b"<html>" if k == "items/raro" else png
    ic = O.Iconos(str(tmp_path / "img"), bajar)
    for k in ("heroes/axe", "heroes/axe", "heroes/caido", "items/raro", "../secreto", "http://x/y"):
        assert ic.get(k) is None
    assert ic.falta == ["heroes/axe", "heroes/caido", "items/raro"]                # una vez cada uno, y solo nombres válidos
    ic.start()
    for _ in range(100):
        if not ic.falta: break
        time.sleep(.02)
    assert ic.get("heroes/axe").shape == (144, 256, 4)
    assert ic.get("heroes/caido") is None and ic.falta == []                       # espera antes de repetir
    assert os.listdir(tmp_path / "img") == ["heroes_axe.png"]
    otro = O.Iconos(str(tmp_path / "img"), lambda k: 1 / 0)
    assert otro.traer("heroes/axe").shape == (144, 256, 4)                         # la segunda vez sale del disco
    for k in [a[0] for a in O.AVISOS] + ["rec", "talento", "heroes/axe"]:
        m = cv2.imdecode(np.frombuffer(ic.celda(ic.get(k), 50, 31), np.uint8), 1)
        assert m.shape == (31, 50, 3) and m.std() > 0 or k == "heroes/axe"
    assert ic.get("nada") is None


def test_reloj_al_segundo():
    """Segundos enteros, cada medio segundo y con retraso variable: la hora calculada queda a menos de medio segundo."""
    import random
    r = random.Random(3)
    st = lambda c, p=False: {"map": {"game_state": G.LIVE, "matchid": "77", "clock_time": c, "paused": p}, "player": {"team_name": "dire"}, "hero": {"id": 2}}
    err, t = [], 1000.0
    while t < 1060:
        G.on_game(st(int(t - 700)), t + .1 + r.random() * .3)
        t += .5
        if t > 1005:
            s = G.snapshot(t + .45)
            err.append(s["hora"] - (t + .45 - 700))
            assert abs(O.reloj(s, 2) - s["hora"] - 2) < .01
    assert max(map(abs, err)) < .5 and max(err) <= 0
    G.on_game(st(360, True), 1061)
    assert "hora" not in G.snapshot(1062) and O.reloj(G.snapshot(1062), 1) == 360      # en pausa no corre
    G.on_game(st(361), 1100)
    assert 360.9 < G.snapshot(1100)["hora"] < 361.1                                    # y al volver no arrastra lo viejo


def test_ulti():
    ab = lambda **k: {"abilities": {"ability0": {"name": "axe_berserkers_call", "level": 4, "cooldown": 9, "ultimate": False},
                                    "ability3": {"name": "axe_culling_blade", "level": 1, "cooldown": 0, "ultimate": True, "passive": False, **k}}}
    assert G.ulti({}) is False and G.ulti(ab()) == ["axe_culling_blade", 0] and G.ulti(ab(cooldown=61)) == ["axe_culling_blade", 61]
    assert G.ulti(ab(level=0)) is None and G.ulti(ab(passive=True)) is None and G.ulti(ab(name="../x")) is None
    st = {"map": {"game_state": G.LIVE, "matchid": "78", "clock_time": 1800}, "player": {"team_name": "dire"}, "hero": {"id": 2}}
    G.on_game({**st, **ab(cooldown=61)}, 5000)
    ls = O.lineas(G.snapshot(5001), 1)
    assert ("Tu ulti", "0:59", O.MUT, "abilities/axe_culling_blade") in ls
    assert {"poder", "oro", "sab"} <= {r[3] for r in ls}                       # las runas siguen saliendo tarde en la partida
    G.on_game({**st, **ab()}, 5002)
    assert ("Tu ulti", "Lista", O.OK, "abilities/axe_culling_blade") in O.lineas(G.snapshot(5002))


def test_habilidades_items_tp_y_wards():
    d = {"map": {"game_state": G.LIVE, "matchid": "79", "clock_time": 1800, "ward_purchase_cooldown": 41}, "player": {"team_name": "dire"},
         "hero": {"id": 2, "alive": True, **{f"talent_{i}": i == 1 for i in range(1, 9)}},
         "abilities": {"ability0": {"name": "axe_battle_hunger", "level": 4, "ultimate": False}, "ability1": {"name": "x", "level": 0},
                       "ability2": {"name": "../../x", "level": 1}, "ability3": "nada"},
         "items": {"slot0": {"name": "item_blink", "cooldown": 9}, "slot1": {"name": "item_black_king_bar", "cooldown": 70.2}, "slot2": {"name": "empty"},
                   "slot3": {"name": "item_vanguard", "passive": True}, "teleport0": {"name": "empty"}}}
    s = G.compact(d)
    assert s["habs"] == [["axe_battle_hunger", 4, False]] and s["tals"] == 1 and s["wards"] == 41
    assert s["recargas"] == [["blink", 9], ["black_king_bar", 70]] and s["tp"] == 0
    assert G.tp({"items": {"teleport0": {"name": "item_tpscroll", "charges": 2}}}) == 2 and G.tp({"items": {}}) is None
    viejo = G.compact({"map": {}, "player": {}, "hero": {}})
    assert viejo["habs"] is None and viejo["tals"] is None and viejo["tp"] is None and viejo["wards"] is None and viejo["recargas"] == []
    G.on_game(d, 6000)
    assert G.on_web("/gsi/vista", {"match_id": "79", "avisos": ["tp", "wards"], "recarga": ["black_king_bar", "../x", 3]}, 6000) == 200
    ls = O.lineas(G.snapshot(6001))
    assert ("Black King Bar", "1:09", O.MUT, "items/black_king_bar") in ls and not any("Blink" in r[0] for r in ls)
    assert ("TP", "No llevas", O.WARN, "items/tpscroll") in ls and ("Wards", "0:40", O.MUT, "items/ward_observer") in ls


def test_overlay_de_prueba():
    G.STATE.clear(); G.VISTA.clear()
    assert G.on_web("/gsi/vista", {"prueba": True}, 8000) == 200
    s = G.snapshot(8001)
    assert O.lineas(s)[0][0] == "Ejemplo de Draftor" and O.lineas(s, 20) == [] and O.lineas(G.snapshot(8020)) == []
    assert not O.prueba({**s, "connected": True, "game_state": O.LIVE})            # en partida ya se ve lo real
    G.PRUEBA[0] = 0


def test_overlay_avisa_si_la_voz_esta_muda():
    G.on_game({"map": {"game_state": G.LIVE, "matchid": "80", "clock_time": 700}, "player": {"team_name": "dire"}, "hero": {"id": 2}}, 7000)
    G.on_web("/gsi/vista", {"match_id": "80", "voz": "toca"}, 7000)
    assert O.lineas(G.snapshot(7001))[0][:2] == ("Sin voz: toca la página", None)
    G.on_web("/gsi/vista", {"match_id": "80", "voz": "<x>"}, 7001)
    assert not any("voz" in r[0] for r in O.lineas(G.snapshot(7001)))


def test_flecha_sobre_el_poder():
    """Encuentra el poder en la barra, también en gris y con números encima; si no está, no señala nada."""
    import cv2, numpy as np
    r = np.random.default_rng(4)
    def icono():
        m = cv2.resize(r.integers(0, 255, (9, 9, 3), np.uint8), (128, 128), interpolation=cv2.INTER_CUBIC)
        return np.dstack([m, np.full((128, 128), 255, np.uint8)])
    ics = [icono() for _ in range(5)]
    for k, base in ((1, 48), (1, 57), (1, 64), (1, 74), (1440 / 1080, 48), (1440 / 1080, 64), (720 / 1080, 48), (720 / 1080, 64)):
        lado, barra = round(base * k), np.full((round(130 * k), round(960 * k), 3), 30, np.uint8)
        for i, m in enumerate(ics[:4]):
            x, y = round((300 + round(base * 1.24) * i) * k), round(35 * k)
            p = cv2.resize(m[:, :, :3], (lado, lado), interpolation=cv2.INTER_AREA)
            if i == 1:
                p = cv2.cvtColor(cv2.cvtColor(p, cv2.COLOR_BGR2GRAY) // 2, cv2.COLOR_GRAY2BGR)
            barra[y:y + lado, x:x + lado] = p
            cv2.putText(barra, "110", (x + lado // 2, y + lado - 2), 0, .4 * k, (255, 200, 90), 1)
        for i, m in enumerate(ics[:4]):
            x, y, n = O.ubicar(barra, m, [], k)
            assert abs(x - (300 + round(base * 1.24) * i) * k) <= 3 and abs(y - 35 * k) <= 3 and abs(n - lado) <= 3
        assert O.ubicar(barra, ics[4], [(o, 1) for o in ics[:4]], k) is None and O.ubicar(np.zeros_like(barra), ics[0], [(o, -1) for o in ics[1:]], k) is None
        if k < 1:
            continue
        # la ulti sin aprender, casi una mancha, se busca en la fila de otro poder y del lado que toca
        x, y = round((300 + round(base * 1.24) * 3) * k), round(35 * k)
        p = cv2.resize(cv2.cvtColor(ics[3][:, :, :3], cv2.COLOR_BGR2GRAY), (lado, lado), interpolation=cv2.INTER_AREA).astype(np.float32)
        barra[y:y + lado, x:x + lado] = np.clip(p * .12 + 40 + r.normal(0, 2, p.shape), 0, 255).astype(np.uint8)[:, :, None]
        guia = O.claro(barra, ics[0], k)
        a, b, _ = O.en_fila(barra, ics[3], guia, 1, k)
        assert abs(a - x) <= 4 and abs(b - y) <= 4
        assert O.en_fila(barra, ics[3], guia, -1, k) is None and O.en_fila(barra, ics[4], guia, 1, k) is None
        assert O.sigue(barra, ics[3], (a, b, _), k) and not O.sigue(barra, ics[4], (a, b, _), k)


def test_que_senalar():
    s = {"connected": True, "game_state": O.LIVE, "poderes": ["axe_berserkers_call", "axe_battle_hunger"], "vista": {"flecha": True, "sube": "Battle Hunger", "sube_ico": "abilities/axe_battle_hunger"}}
    assert O.objetivo(s) == ("abilities/axe_battle_hunger", False)
    assert O.objetivo({**s, "vista": {"flecha": True, "sube": "Un talento", "sube_ico": ""}}) == ("abilities/axe_berserkers_call", True)
    assert O.objetivo({**s, "vista": {"flecha": True, "sube": "", "sube_ico": ""}}) is None and O.objetivo({**s, "vista": None}) is None
    assert O.objetivo({**s, "connected": False}) is None
    assert O.objetivo({**s, "vista": {**s["vista"], "flecha": False}}) is None                # apagada no mira la pantalla
    assert G.poderes({"abilities": {"ability10": {"name": "j"}, "ability2": {"name": "c"}, "ability0": {"name": "a"}, "ability1": {"name": "../x"}}}) == ["a", "c", "j"]
    assert G.poderes({}) == []


def test_panel_de_compras():
    G.on_game({"map": {"game_state": G.LIVE, "matchid": "81", "clock_time": 900}, "player": {"team_name": "dire"}, "hero": {"id": 2}}, 8000)
    v = {"match_id": "81", "tienda": {"sug": [["Black King Bar", "Faltan 1.150, min 18 a 24", "items/black_king_bar"], ["x"], 7, ["", "a", ""]],
         "contra": [{"t": "Contra su evasión", "h": ["heroes/axe", "../x", 3], "its": [["Monkey King Bar", "y" * 200, "http://x"]]}, "mal", {"t": 5}]}}
    assert G.on_web("/gsi/vista", v, 8000) == 200
    p = G.snapshot(8001)["vista"]["tienda"]
    assert p["sug"] == [["Black King Bar", "Faltan 1.150, min 18 a 24", "items/black_king_bar"]]
    assert p["contra"][0] == {"t": "Contra su evasión", "h": ["heroes/axe"], "its": [["Monkey King Bar", "y" * 80, ""]]}
    for malo in (None, 5, [], {"sug": 3, "contra": {}}):
        assert G.on_web("/gsi/vista", {"match_id": "81", "tienda": malo}, 8001) == 200 and G.snapshot(8002)["vista"]["tienda"] is None


def test_filas_de_compras():
    t = {"sug": [["Black King Bar", "Faltan 1.150, min 18 a 24", "items/black_king_bar"], ["Blink Dagger", "Ya te alcanza, min 14", "items/blink"], ["Satanic", "Faltan 5.000", ""]],
         "contra": [{"t": "Contra su evasión", "h": ["heroes/a", "heroes/b", "heroes/c"], "its": [["Monkey King Bar", "x", "items/monkey_king_bar"], ["Otro", "x", ""]]}]}
    s = {"connected": True, "game_state": O.LIVE, "vista": {"item": ["Black King Bar", 1150], "tienda": t}}
    assert O.compras(s) == [("Blink Dagger", "Te alcanza", O.OK, "items/blink", []), ("Satanic", "Faltan 5.000", O.INK, "", []),
                            ("Monkey King Bar", "", O.INK, "items/monkey_king_bar", ["heroes/a", "heroes/b"])]
    assert O.compras({**s, "vista": None}) == O.compras({**s, "connected": False}) == O.compras({**s, "game_state": "x"}) == []


def test_noche_y_dia():
    s = lambda c: {"connected": True, "game_state": O.LIVE, "clock": c, "age": 0, "vista": {"avisos": ["noche", "dia"]}}
    f = lambda c: [r[:2] for r in O.lineas(s(c)) if r[3] in ("noche", "dia")]
    assert f(280) == [("Noche", "0:20")] and f(301) == [("Día", "4:59")] and f(2334) == [("Día", "1:06")] and f(2401) == [("Noche", "4:59")]
    assert not [r for r in O.lineas({**s(280), "vista": {"avisos": []}}) if r[3] in ("noche", "dia")]


def test_consejos():
    import gsi_server as G
    d = {"map": {"clock_time": 900}, "player": {"gold": 2000, "gold_unreliable": 1800, "deaths": 4},
         "hero": {"health_percent": 80, "mana_percent": 65}, "abilities": {"ability3": {"name": "x_ulti", "level": 1, "ultimate": True, "can_cast": True}}}
    s = G.compact(d)
    assert (s["vida"], s["mana"], s["muertes"], s["inseguro"], s["ulti_ok"]) == (80, 65, 4, 1800, True)
    v = G.compact({"map": {}, "player": {"deaths": "x"}, "hero": {}})
    assert v["muertes"] is None and v["inseguro"] is None and v["ulti_ok"] is None
    b = {"connected": True, "game_state": O.LIVE, "clock": 900, "age": 0, "vista": {"avisos": []}}
    con = O.lineas({**b, "vista": {"avisos": [], "tip": ["Listo para pelear", "Tienes ulti y Blink", "items/blink"]}})
    assert [r[0] for r in con[-2:]] == ["Listo para pelear", "Tienes ulti y Blink"] and con[:-2] == O.lineas(b)


def test_roshan_alijo_y_varita():
    for x in (G.STATE, G.VISTA, G.ROSHAN, G.VISTOS, G.ALIJO, G.RELOJ):
        x.clear()
    def juego(c, now, ev=None, mid="77", **it):
        G.on_game({"map": {"game_state": G.LIVE, "matchid": mid, "clock_time": c, "game_time": c + 90}, "player": {"team_name": "dire", "gold": 1},
                   "hero": {"id": 2, "health_percent": 30, "alive": True}, "items": it or {"slot0": {"name": "empty"}}, **({"events": ev} if ev else {})}, now)
        return G.snapshot(now)
    assert [G.ventana(n) for n in (1, 2, 3, 4, 9)] == [(480, 660), (420, 600), (360, 540), (300, 480), (300, 480)]
    assert "roshan" not in juego(1200, 0)
    avisa = lambda que, now, mid="77": G.on_web("/gsi/roshan", {"que": que, "match_id": mid}, now)
    assert avisa("murio", 0, "1") == 400 and avisa("otra", 0) == 400
    assert avisa("murio", 0) == avisa("murio", 5) == 200                       # dos toques seguidos cuentan una vez
    assert G.snapshot(5)["roshan"] == {"n": 1, "desde": 1680, "hasta": 1860, "vence": 1500}
    filas = lambda s: {r[0]: r[1] for r in O.lineas({**s, "vista": {"avisos": ["rosh", "alijo", "vari", "cata", "neu"]}})}
    f = filas(G.snapshot(0))
    assert f["Aegis"] == "5:00" and f["Roshan"] == "8:00"
    assert filas(juego(1700, 500))["Roshan quizá vivo"] == "2:40" and filas(juego(1900, 700))["Roshan"] == "Vivo"
    # Dota lo cuenta: la segunda muerte vuelve un minuto antes, y el Aegis corre desde que se toma
    ev = [{"game_time": 1990, "event_type": "roshan_killed"}, {"game_time": 2000, "event_type": "aegis_picked_up"}]
    for i in range(3):
        s = juego(1920 + i, 720 + i, ev)
    assert s["roshan"] == {"n": 2, "desde": 2320, "hasta": 2500, "vence": 2210}
    assert avisa("deshacer", 723) == 200 and G.snapshot(723)["roshan"]["n"] == 1
    for malo in ("x", [1, {"event_type": "roshan_killed"}], {"a": {"game_time": "1"}}):
        juego(1930, 730, malo)
    # alijo y varita
    palo = {"slot1": {"name": "item_magic_wand", "charges": 12, "cooldown": 0}, "stash0": {"name": "item_blink"}, "stash1": {"name": "empty"}}
    juego(2000, 800, **palo); s = juego(2050, 850, **palo)
    assert (s["alijo"], s["alijo_s"], s["varita"]) == (["blink"], 50, 12)
    assert filas(s)["En el alijo"] == "1 item" and filas(s)["Usa la varita"] == "12 cargas"
    palo["slot1"]["cooldown"] = 9
    s = juego(2060, 860, slot1=palo["slot1"])
    assert s["varita"] == 0 and s["alijo_s"] == 0
    assert "roshan" not in juego(10, 900, mid="78")                             # partida nueva
    f = lambda c: sorted((r[0], r[1]) for r in O.lineas({"connected": True, "game_state": O.LIVE, "clock": c, "age": 0, "vista": {"avisos": ["cata", "cata2", "neu", "neu4"]}}) if r[3][:4] in ("cata", "neu", "neu4"))
    assert f(290) == [("Catapulta", "0:10")] and f(1940) == [("Catapulta", "0:10")] and f(2990) == [("Catapulta", "0:10"), ("Neutrales nuevos", "0:10")] and f(700) == []
    assert all(O.dibujo(k) is not None for k in ("neu", "neu4", "cata", "cata2", "rosh"))


def test_roshan_deshacer_y_eventos():
    for x in (G.STATE, G.VISTA, G.ROSHAN, G.VISTOS, G.ALIJO, G.RELOJ):
        x.clear()
    def juego(c, now, ev=(), **it):
        G.on_game({"map": {"game_state": G.LIVE, "matchid": "88", "clock_time": c, "game_time": c + 90}, "player": {"gold": 1},
                   "hero": {"id": 2}, "items": it, "events": list(ev)}, now)
        return G.snapshot(now).get("roshan")
    avisa = lambda que, now: G.on_web("/gsi/roshan", {"que": que, "match_id": "88"}, now)
    murio = lambda c: {"game_time": c + 90, "event_type": "roshan_killed"}
    toma = lambda c: {"game_time": c + 90, "event_type": "aegis_picked_up"}
    assert avisa("murio", 0) == 400                                             # no hay partida
    # Dota repite el evento: deshacer no lo revive, y una muerte nueva sí cuenta
    juego(1000, 0)
    assert juego(1001, 1, [murio(1000)])["n"] == 1
    avisa("deshacer", 1)
    assert juego(1003, 3, [murio(1000)]) is None
    # Marcada a mano 10 segundos tarde: la hora buena es la de Dota, y el Aegis tomado antes de marcar también vale
    juego(2000, 1000); avisa("murio", 1000)
    assert juego(2001, 1001, [toma(1995)])["vence"] == 2295
    assert juego(2002, 1002, [murio(1990), toma(1995)])["desde"] == 1990 + 480
    assert juego(2003, 1003, [murio(1990), {"game_time": 2092, "event_type": "aegis_denied"}])["vence"] is None
    # Dos muertes más a mano, y se deshacen de a una
    juego(2500, 1500); avisa("murio", 1500)
    juego(3000, 2000); avisa("murio", 2000)
    assert G.snapshot(2000)["roshan"] == {"n": 3, "desde": 3360, "hasta": 3540, "vence": 3300}
    assert [(avisa("deshacer", 2000), G.snapshot(2000).get("roshan", {}).get("n"))[1] for _ in range(4)] == [2, 1, None, None]
    assert avisa("murio", 2060) == 400                                          # Dota dejó de mandar datos
    # Datos raros: no tumban el receptor
    for ev in (None, 5, "x", [None, [], {"event_type": ["roshan_killed"], "game_time": 1}, {"event_type": {}, "game_time": True}], {"a": None}):
        G.on_game({"map": {"game_state": G.LIVE, "matchid": "88", "clock_time": 3100, "game_time": 3190}, "events": ev, "items": {"stash0": ev, "slot0": {"name": "item_magic_wand", "charges": "x"}}}, 2100)
    assert G.snapshot(2100)["varita"] == 0
    for it, n in (({"name": "item_magic_stick", "item_charges": 9}, 9), ({"name": "item_magic_wand", "charges": None, "item_charges": 15}, 15),
                  ({"name": "item_magic_wand", "charges": 15, "cooldown": 3}, 0)):
        assert G.varita({"items": {"slot5": it}}) == n
    assert G.varita({"items": {"slot6": {"name": "item_magic_wand", "charges": 20}}}) == 0  # en la mochila no cuenta


def test_horas_de_neutrales_y_catapulta():
    horas = {k: list(range(a, min(z, 2400 if k != "neu4" else z) + 1, e)) for k, _, a, e, z in O.AVISOS}
    assert horas["neu"] == [900, 1800] and horas["neu4"] == [3000]
    assert horas["cata"] == [300, 600, 900, 1200, 1500] and horas["cata2"] == [1800, 1950, 2100, 2250, 2400]
    f = lambda c, k: [r[1] for r in O.lineas({"connected": True, "game_state": O.LIVE, "clock": c, "age": 0, "vista": {"avisos": [k]}}) if r[3] == k]
    assert f(779, "neu") == [] and f(780, "neu") == ["2:00"] and f(2879, "neu4") == [] and f(2880, "neu4") == ["2:00"]
    assert f(254, "cata") == [] and f(255, "cata") == ["0:45"] and f(1755, "cata2") == ["0:45"] and f(1501, "cata") == []


def test_retratos_propios_solo_para_dibujar(tmp_path, monkeypatch):
    """El overlay dibuja el retrato de Draftor; lo que se compara con la pantalla sigue siendo la imagen de Valve."""
    import cv2, numpy as np
    valve, mio = (cv2.imencode(".png", np.full((72, 128, 4), v, np.uint8))[1].tobytes() for v in (40, 220))
    d = tmp_path / "web" / "assets" / "draftor" / "overlay"
    d.mkdir(parents=True)
    (tmp_path / "web" / "heroes-id.json").write_text('{"sven": 18, "luna": 48}')
    (d / "18.png").write_bytes(mio)
    monkeypatch.setattr(O, "WEB", str(tmp_path / "web"))
    ic = O.Iconos(str(tmp_path / "img"), lambda k: valve)
    ic.im["heroes/sven"] = ic.im["abilities/x_y"] = ic.traer("heroes/sven")
    assert ic.ver("heroes/sven")[0, 0, 0] == 220 and ic.get("heroes/sven")[0, 0, 0] == 40
    assert ic.ver("heroes/luna").std() > 0 and "heroes/luna" not in ic.falta       # falta ese retrato: iniciales
    assert ic.ver("abilities/x_y")[0, 0, 0] == 40
    ic.arte = False
    assert ic.ver("heroes/sven")[0, 0, 0] != 220 and ic.get("abilities/x_y")[0, 0, 0] == 40
    monkeypatch.setattr(O, "WEB", str(tmp_path / "nada"))                          # en el servidor no vienen
    ic = O.Iconos(str(tmp_path / "img"), lambda k: valve)
    assert ic.ver("heroes/luna") is None and ic.falta == ["heroes/luna"]


def test_128_ids_coinciden_con_la_lista():
    ids = json.load(open(os.path.join(os.path.dirname(__file__), "..", "web", "heroes-id.json")))
    assert len(ids) == len(set(ids.values())) == 128 and (ids["sven"], ids["axe"], ids["furion"]) == (18, 2, 53)
    a = os.path.join(os.path.dirname(__file__), "..", "web", "assets", "draftor")
    if os.path.isdir(a):                                                            # solo donde están los retratos
        for c, e in (("heroes", "webp"), ("avatars", "webp"), ("covers", "webp"), ("overlay", "png")):
            assert {f"{i}.{e}" for i in ids.values()} == set(os.listdir(os.path.join(a, c)))
