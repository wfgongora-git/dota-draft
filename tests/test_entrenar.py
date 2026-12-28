"""Partidas simuladas con efectos conocidos: ¿filtra los modos y aprende lo que hay?"""
import json, os, random, sqlite3, sys, urllib.parse, re
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import entrenar as E

NOW = 1_797_900_000
random.seed(4)
S = {h: random.gauss(0, .18) for h in range(1, 129)}


def match(i):
    hs = random.sample(range(1, 129), 10)
    a, d = hs[:5], hs[5:]
    mode = random.choices([19, 23, 22, 18], [60, 20, 18, 2])[0]
    L = sum(S[h] for h in a) - sum(S[h] for h in d) + .08
    if mode == 19:  # el evento tiene el balance al revés: si se cuela, el modelo se daña
        L = -3 * L
    if i % 50 == 0:
        a = [0] * 5
    return dict(match_id=i, start_time=NOW - (9_160_000_000 - i) // 20, duration=2000, lobby_type=12 if mode == 19 else 7,
                game_mode=mode, avg_rank_tier=random.choice([14, 22, 25, 44, None]), radiant_win=random.random() < 1 / (1 + 2.718281828 ** -L),
                radiant_team=a, dire_team=d)


def run(tmp_path, monkeypatch, sql_ok, extra=()):
    calls = []

    def get(self, path, tries=4, timeout=40):
        if self.left <= 0:
            raise E.SinRespuesta("cupo")
        self.left -= 1
        calls.append(path)
        if path.startswith("/players"):
            return {"rank_tier": 15, "profile": {"personaname": "Jugador"}}
        if path == "/constants/patch":
            return [{"name": "7.42", "date": "2020-11-18T21:28:07.019Z"}]
        if path.startswith("/explorer"):
            if not sql_ok:
                raise E.SinRespuesta("400")
            q = urllib.parse.unquote(path)
            lo = int(re.search(r"match_id>=(\d+)", q)[1])
            rows = [match(i) for i in range(lo, lo + E.WINDOW, 60)]
            return {"rows": [r for r in rows if r["game_mode"] == 22 and r["avg_rank_tier"] and 10 <= r["avg_rank_tier"] <= 29], "err": None}
        top = int((re.search(r"less_than_match_id=(\d+)", path) or [0, 9_160_000_000])[1])
        return [match(i) for i in range(top - 100, top)]
    monkeypatch.setattr(E.Api, "get", get)
    monkeypatch.setattr(E.time, "time", lambda: NOW)
    db, out = str(tmp_path / "p.db"), str(tmp_path / "m.json")
    monkeypatch.setattr(sys, "argv", ["x", "--account", "1", "--db", db, "--out", out, "--delay", "0", *extra])
    E.main()
    return db, json.load(open(out)), calls


def corr(m):
    import numpy as np
    return float(np.corrcoef([S[int(h)] for h in m["hero"]], list(m["hero"].values()))[0, 1])


def test_sql(tmp_path, monkeypatch):
    c = sqlite3.connect(tmp_path / "p.db")  # base de la versión 1
    c.execute("CREATE TABLE m (id INTEGER PRIMARY KEY, w INTEGER, r INTEGER, a TEXT, d TEXT)")
    c.execute("INSERT INTO m VALUES (1,1,15,'0,1,2,3,4','0,5,6,7,8')"); c.commit(); c.close()
    db, m, calls = run(tmp_path, monkeypatch, True, ("--new", "20000"))
    print(m["matches"], m["test_accuracy"], m["test_baseline"], m["pair_scale"], m["C"], corr(m), len(calls))
    assert m["matches"] >= 20000 and m["useful"] and m["test_accuracy"] > m["test_baseline"] + .03 and corr(m) > .9
    # segunda corrida: no repite las ventanas ya completas
    before = len(calls)
    _, _, calls2 = run(tmp_path, monkeypatch, True, ("--new", "500"))
    ks = lambda cs: [re.search(r"match_id>=(\d+)", urllib.parse.unquote(p))[1] for p in cs if "explorer" in p]
    assert not set(ks(calls)[1:]) & set(ks(calls2))
    # sin conexión también entrena
    _, m3, calls3 = run(tmp_path, monkeypatch, True, ("--new", "0"))
    assert calls3 == [] and m3["min_rank"] == 10


def test_paginas(tmp_path, monkeypatch):
    db, m, calls = run(tmp_path, monkeypatch, False, ("--new", "8000", "--max-calls", "800"))
    print(m["matches"], m["test_accuracy"], m["test_baseline"], corr(m), len(calls))
    assert corr(m) > .75 and len(calls) <= 800


def test_aliados():
    """Dos héroes que ganan mucho juntos: se nota en el modelo. Sin sinergia, no se inventa."""
    import numpy as np
    def partidas(extra, n=24000):
        r, out = np.random.default_rng(5), []
        for i in range(n):
            hs = (r.permutation(24)[:10] + 1).tolist()
            a, d = hs[:5], hs[5:]
            L = sum(S[h] for h in a) - sum(S[h] for h in d) + extra * ({1, 2} <= set(a)) - extra * ({1, 2} <= set(d))
            out.append((i, int(r.random() < 1 / (1 + np.exp(-L))), a, d, 0))
        return out
    m = E.train(partidas(1.2))
    assert m["ally_scale"] and max(m["ally"], key=m["ally"].get) == "1_2" and m["ally"]["1_2"] > .3
    X = E.features([(0, 1, [1, 2, 3, 4, 5], [6, 7, 8, 9, 10], 0)], list(range(1, 11)), 0, .5)
    assert X.nnz == 30 and X[0, 10 + 100 + 1] == .5 and X[0, 10 + 100 + 5 * 10 + 6] == -.5
    m = E.train(partidas(0))
    assert not m["ally"] or max(abs(v) for v in m["ally"].values()) < .06
