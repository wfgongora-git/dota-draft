#!/usr/bin/env python3
"""Aprende en qué orden sube la gente de tu rango las habilidades de cada héroe.

Toma partidas All Pick que entrenar.py ya encontró, le pide a OpenDota el detalle de algunas (una llamada por
partida, 10 jugadores en cada una) y escribe habilidades.json para la página. Escoge primero las partidas con los
héroes que menos ejemplos tienen. Lo recogido queda guardado: cada corrida suma.

Uso:  python3 habilidades.py --partidas partidas.db --db habilidades.db --out /var/www/dota-draft/habilidades.json
"""
import argparse, collections, json, os, re, sqlite3, statistics, sys
from entrenar import Api, SinRespuesta, team

NIVELES = [*range(1, 17), 18, 20]      # niveles en los que se recibe un punto (después solo quedan talentos)
MIN_HEROE, MIN_ROL, MIN_PASO = 30, 60, 25


def abrir(path):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS vistas (id INTEGER PRIMARY KEY)")
    db.execute("CREATE TABLE IF NOT EXISTS subidas (partida INTEGER, heroe INTEGER, t INTEGER, rol TEXT, orden TEXT, "
               "PRIMARY KEY (partida, heroe))")
    return db


def jugadores(m):
    """(héroe, rol, orden) de cada jugador. Core o support según el oro dentro de su equipo, como hace OpenDota."""
    out = []
    ps = [p for p in m.get("players") or [] if isinstance(p, dict) and p.get("hero_id")]
    for lado in (True, False):
        eq = sorted((p for p in ps if (p.get("player_slot", 0) < 128) == lado), key=lambda p: -(p.get("gold_per_min") or 0))
        for i, p in enumerate(eq):
            orden = [x for x in p.get("ability_upgrades_arr") or [] if type(x) is int]
            if len(orden) >= 6:
                out.append((p["hero_id"], "core" if i < 3 else "support", orden))
    return out


def elegir(cand, n, cuantas):
    """Las partidas que más ayudan ahora: las que tienen héroes con pocos ejemplos."""
    return sorted(cand, key=lambda c: -sum(1 / (1 + n[h]) for h in c[1]))[:cuantas]


def recoger(api, db, cand, tope):
    n = collections.Counter(dict(db.execute("SELECT heroe, COUNT(*) FROM subidas GROUP BY heroe")))
    hechas = {r[0] for r in db.execute("SELECT id FROM vistas")}
    cand, ok, mal = [c for c in cand if c[0] not in hechas], 0, 0
    while cand and ok < tope and mal < 5:
        lote = elegir(cand, n, min(50, tope - ok))
        usadas = {c[0] for c in lote}
        cand = [c for c in cand if c[0] not in usadas]
        for mid, _, t in lote:
            try:
                m = api.get(f"/matches/{mid}", tries=2)
                mal = 0
            except SinRespuesta as e:
                if "HTTP 404" not in str(e):
                    mal += 1
                    if api.left <= 0 or mal >= 5:
                        print(f"  {e}. Se sigue en la próxima corrida.")
                        return ok
                    continue
                m = {}
            db.execute("INSERT OR IGNORE INTO vistas VALUES (?)", (mid,))
            for h, rol, orden in jugadores(m if isinstance(m, dict) else {}):
                db.execute("INSERT OR IGNORE INTO subidas VALUES (?,?,?,?,?)", (mid, h, t, rol, ",".join(map(str, orden))))
                n[h] += 1
            ok += 1
        db.commit()
        if ok % 250 == 0:
            print(f"  {ok} partidas revisadas", flush=True)
    return ok


def camino(ordenes, puntos=len(NIVELES)):
    """El orden más común. En cada punto sigue a quienes van igual hasta ahí; si quedan pocos, usa el momento
    típico en que se sube cada habilidad. Nunca inventa más niveles de los que la gente sube."""
    sec, tengo, grupo = [], collections.Counter(), ordenes
    while len(sec) < puntos:
        i = len(sec)
        grupo = [o for o in grupo if len(o) > i]
        if len(grupo) < MIN_PASO:
            break
        sig = collections.Counter(o[i] for o in grupo).most_common(1)[0][0]
        sec.append(sig)
        tengo[sig] += 1
        # "ir igual" es tener los mismos puntos, aunque los haya puesto en otro orden
        grupo = [o for o in ordenes if len(o) > i and collections.Counter(o[:i + 1]) == tengo]
    donde = collections.defaultdict(list)
    for o in ordenes:
        c = collections.Counter()
        for i, x in enumerate(o[:puntos + 4]):
            c[x] += 1
            donde[x, c[x]].append(i)
    minimo = max(3, len(ordenes) * .3)
    resto = sorted((statistics.median(v), -len(v), x, k) for (x, k), v in donde.items() if k > tengo[x] and len(v) >= minimo)
    for _, _, x, k in resto:
        if len(sec) < puntos and k == tengo[x] + 1:
            sec.append(x)
            tengo[x] += 1
    return sec


def limpio(s):
    return re.sub(r"\s+", " ", re.sub(r"\{[^}]*\}", "", str(s or ""))).strip()


def resumir(filas, nombres, datos, talentos):
    """filas: (héroe, rol, orden). Devuelve lo que necesita la página, por héroe."""
    por = collections.defaultdict(list)
    es_talento = lambda x: nombres.get(str(x), "").startswith("special_bonus_")
    for h, rol, o in filas:
        por[h].append((rol, [x for x in o if str(x) in nombres and nombres[str(x)] != "special_bonus_attributes"]))
    out = {}
    for h, l in por.items():
        if len(l) < MIN_HEROE:
            continue
        usadas, d = [], {"n": len(l)}
        for rol in ("core", "support", "todos"):
            os_ = [o for r, o in l if rol in (r, "todos") and len(o) >= 6]
            if len(os_) < (MIN_HEROE if rol == "todos" else MIN_ROL):
                continue
            sec = []
            for x in camino(os_):
                if es_talento(x):
                    sec.append(-1)  # cuál talento va aparte
                else:
                    if x not in usadas:
                        usadas.append(x)
                    sec.append(usadas.index(x))
            d[rol] = {"n": len(os_), "o": sec}
        d["ab"] = [[limpio((datos.get(nombres[str(x)]) or {}).get("dname")) or nombres[str(x)],
                    (datos.get(nombres[str(x)]) or {}).get("img") or ""] for x in usadas]
        tal = []
        cuenta = collections.Counter(nombres[str(x)] for _, o in l for x in set(o) if es_talento(x))
        for nivel in (1, 2, 3, 4):
            par = [t["name"] for t in talentos.get(h, []) if t.get("level") == nivel]
            total = sum(cuenta[p] for p in par)
            tal.append([[limpio((datos.get(p) or {}).get("dname")), round(100 * cuenta[p] / total)] for p in par] if total >= 20 else [])
        d["tal"] = tal
        out[h] = d
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--partidas", default="partidas.db", help="base que llena entrenar.py")
    ap.add_argument("--db", default="habilidades.db")
    ap.add_argument("--out", default="habilidades.json")
    ap.add_argument("--new", type=int, default=900, help="partidas nuevas por corrida; cada una es una llamada a OpenDota")
    ap.add_argument("--key", default=os.environ.get("OPENDOTA_KEY"))
    ap.add_argument("--delay", type=float, default=1.2)
    a = ap.parse_args()
    if not os.path.exists(a.partidas):
        sys.exit("Todavía no hay partidas: primero tiene que correr entrenar.py.")
    src = sqlite3.connect(f"file:{os.path.abspath(a.partidas)}?mode=ro", uri=True, timeout=60)
    r = src.execute("SELECT v FROM meta WHERE k='patch'").fetchone()
    parche, desde = json.loads(r[0]) if r else ["", 0]
    db, api = abrir(a.db), Api(a.key, a.new + 60, a.delay)
    cand = [(i, team(x) + team(y), t) for i, x, y, t in
            src.execute("SELECT id, a, d, t FROM partidas WHERE t>=? ORDER BY id DESC LIMIT 40000", (desde,))]
    if a.new:
        print(f"Habilidades: buscando el orden en hasta {a.new} partidas de tu rango…", flush=True)
        print(f"  {recoger(api, db, cand, a.new)} partidas nuevas.")
    try:
        nombres, datos = api.get("/constants/ability_ids"), api.get("/constants/abilities")
        ha, heroes = api.get("/constants/hero_abilities"), api.get("/constants/heroes")
    except SinRespuesta as e:
        sys.exit(f"{e}. Lo recogido queda guardado; se publica en la próxima corrida.")
    talentos = {int(i): (ha.get(h.get("name")) or {}).get("talents") or [] for i, h in heroes.items()}
    db.execute("DELETE FROM subidas WHERE t<?", (desde,))
    db.commit()
    filas = [(h, rol, [int(x) for x in o.split(",")]) for h, rol, o in db.execute("SELECT heroe, rol, orden FROM subidas")]
    res = resumir(filas, nombres, datos, talentos)
    n = db.execute("SELECT COUNT(DISTINCT partida) FROM subidas").fetchone()[0]
    tmp = a.out + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump({"v": 1, "parche": parche, "partidas": n, "heroes": res}, f, ensure_ascii=False, separators=(",", ":"))
    os.chmod(tmp, 0o644)
    os.replace(tmp, a.out)
    print(f"Listo: orden de habilidades de {len(res)} héroes con {n} partidas.")


if __name__ == "__main__":
    main()
