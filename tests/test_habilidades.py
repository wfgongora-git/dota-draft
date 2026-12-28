"""Orden de habilidades: con partidas inventadas en las que se sabe la respuesta."""
import json, os, random, sqlite3, sys
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import habilidades as H

Q, W, E, R, T1, T2 = 11, 12, 13, 14, 901, 902
NOM = {"11": "h_q", "12": "h_w", "13": "h_e", "14": "h_r", "901": "special_bonus_a", "902": "special_bonus_b", "730": "special_bonus_attributes"}
DAT = {"h_q": {"dname": "Cu", "img": "/q.png"}, "h_w": {"dname": "Doble"}, "special_bonus_a": {"dname": "+{s:value} 20 Damage"}, "special_bonus_b": {"dname": "+5 Armor"}}
A = [Q, W, Q, E, Q, R, Q, W, W, W, T1, R, E, E, E, T1, R, T2]
B = [W, Q, W, E, W, R, W, Q, Q, Q, T1, R, E, E, E, T2, R, T1]


def test_camino():
    rnd = random.Random(1)
    def ruido(o):
        o = list(o)
        for _ in range(2):
            i = rnd.randrange(len(o) - 1); o[i], o[i + 1] = o[i + 1], o[i]
        return o
    got = H.camino([ruido(A) for _ in range(300)] + [ruido(B) for _ in range(120)])
    assert len(got) == 18 and got[:7] in (A[:7], [W, Q, Q, E, Q, R, Q])      # gana la mayoría, sin mezclar las dos
    assert all(got.count(x) == A.count(x) for x in (Q, W, E, R))
    assert H.camino([A[:9]] * 40) == A[:9]                                    # no inventa puntos que nadie tuvo


def test_recoger_y_resumir(tmp_path):
    def partida(i):
        ps = [{"hero_id": (1 if s == 0 else 2 if s == 132 else 10 + k), "player_slot": s, "gold_per_min": 900 - 100 * (k % 5),
               "ability_upgrades_arr": [730] + (A if s != 132 else B)} for k, s in enumerate([0, 1, 2, 3, 4, 128, 129, 130, 131, 132])]
        ps[3]["ability_upgrades_arr"] = None; ps[4]["ability_upgrades_arr"] = [Q, W]
        return {"players": ps}
    class Api:
        left, vistas = 999, []
        def get(self, u, tries=1):
            i = int(u.split("/")[-1]); self.vistas.append(i)
            if i == 7: raise H.SinRespuesta("OpenDota no respondió (HTTP 404)")
            return partida(i)
    db, api = H.abrir(str(tmp_path / "h.db")), Api()
    cand = [(i, [1, 11, 12, 13, 14, 15, 16, 17, 18, 2], 100) for i in range(1, 81)]
    assert H.recoger(api, db, cand, 70) == 70 and len(set(api.vistas)) == 70
    H.recoger(api, db, cand, 70)
    assert len(api.vistas) == 80                                              # no repite partidas
    filas = [(h, r, [int(x) for x in o.split(",")]) for h, r, o in db.execute("SELECT heroe, rol, orden FROM subidas")]
    res = H.resumir(filas, NOM, DAT, {1: [{"name": "special_bonus_a", "level": 1}, {"name": "special_bonus_b", "level": 1}]})
    x = res[1]
    assert x["core"]["o"] == [0, 1, 0, 2, 0, 3, 0, 1, 1, 1, -1, 3, 2, 2, 2, -1, 3, -1] and "support" not in x
    assert x["ab"][0] == ["Cu", "/q.png"] and x["ab"][2][0] == "h_e" and x["tal"][0] == [["+ 20 Damage", 50], ["+5 Armor", 50]] and x["tal"][1] == []
    assert "support" in res[2] and 13 not in res and 14 not in res            # sin datos no se publica
    json.dumps(res)
    assert H.elegir([(1, [1, 2], 0), (2, [3, 4], 0)], {1: 900, 2: 900, 3: 0, 4: 5}, 1)[0][0] == 2
