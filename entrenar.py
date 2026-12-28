#!/usr/bin/env python3
"""Descarga partidas de All Pick de tu rango desde OpenDota y entrena el modelo de draft.

Solo cuentan partidas All Pick (ranked y normales): eventos, Turbo, bots y demás modos
tienen otro balance y dañarían el modelo. Las partidas se acumulan en SQLite y el
resultado es model.json, que usa la página para el % de victoria y las sugerencias.

Uso:  python3 entrenar.py --account TU_ID --out /var/www/dota-draft/model.json
      --new 0 entrena con lo guardado, sin descargar.
"""
import argparse, json, os, sqlite3, sys, time, urllib.error, urllib.parse, urllib.request
from datetime import datetime, timezone

API = "https://api.opendota.com/api"
MODES, LOBBIES = {22}, {0, 7}   # 22 = All Pick actual; lobby 0 = normal, 7 = ranked
MIN_DURATION = 600              # menos de 10 min: abandono, no dice nada del draft
WINDOW = 250_000                # IDs de partida por consulta SQL
MIN_MATCHES = 3000


class SinRespuesta(Exception):
    pass


class Api:
    """Cliente con tope de llamadas por corrida y pausa entre llamadas (límite: 60 por minuto)."""

    def __init__(self, key, budget, delay):
        self.key, self.left, self.delay, self.last = key, budget, delay, 0.0

    def get(self, path, tries=4, timeout=40):
        url = API + path
        if self.key:
            url += ("&" if "?" in url else "?") + "api_key=" + self.key
        err = ""
        for i in range(tries):
            if self.left <= 0:
                raise SinRespuesta("se acabó el cupo de llamadas de esta corrida")
            time.sleep(max(0, self.last + self.delay - time.time()))
            self.left -= 1
            self.last = time.time()
            try:
                req = urllib.request.Request(url, headers={"User-Agent": "dota-draft/2"})
                with urllib.request.urlopen(req, timeout=timeout) as r:
                    return json.load(r)
            except urllib.error.HTTPError as e:
                err = f"HTTP {e.code}"
                if e.code != 429 and e.code < 500:
                    break
                wait = 65 if e.code == 429 else 5 * (i + 1)
            except (OSError, ValueError) as e:
                err, wait = str(e), 5 * (i + 1)
            if i + 1 < tries:
                print(f"  {err}; reintento en {wait}s", file=sys.stderr, flush=True)
                time.sleep(wait)
        raise SinRespuesta(f"OpenDota no respondió ({err})")


def team(v):
    if isinstance(v, str):
        v = v.strip("{}").split(",")
    return [int(x) for x in (v or []) if str(x).strip()]


def valid(a, d):
    """5 héroes por lado, con ID real y sin repetidos."""
    return len(a) == 5 and len(d) == 5 and min(a + d) > 0 and len(set(a + d)) == 10


def open_db(path):
    db = sqlite3.connect(path)
    old = db.execute("SELECT 1 FROM sqlite_master WHERE type='table' AND name='m'").fetchone()
    if old:  # versión 1: no guardaba el modo, y la mayoría eran partidas de evento o Turbo
        n = db.execute("SELECT COUNT(*) FROM m").fetchone()[0]
        db.execute("DROP TABLE m")
        db.commit()
        db.execute("VACUUM")
        print(f"Descartadas {n} partidas de la versión anterior: mezclaban eventos y Turbo con All Pick.")
    db.execute("CREATE TABLE IF NOT EXISTS partidas (id INTEGER PRIMARY KEY, t INTEGER, w INTEGER, r INTEGER, a TEXT, d TEXT)")
    db.execute("CREATE TABLE IF NOT EXISTS ventanas (k INTEGER, lo INTEGER, hi INTEGER, PRIMARY KEY (k, lo, hi))")
    db.execute("CREATE TABLE IF NOT EXISTS meta (k TEXT PRIMARY KEY, v TEXT)")
    return db


def meta(db, k, v=None):
    if v is None:
        r = db.execute("SELECT v FROM meta WHERE k=?", (k,)).fetchone()
        return json.loads(r[0]) if r else None
    db.execute("INSERT OR REPLACE INTO meta VALUES (?,?)", (k, json.dumps(v)))
    db.commit()


def store(db, rows, lo, hi):
    """Guarda solo All Pick válidas del rango pedido. Devuelve cuántas eran nuevas."""
    n = 0
    for r in rows:
        a, d, rank = team(r.get("radiant_team")), team(r.get("dire_team")), r.get("avg_rank_tier")
        if (r.get("game_mode") not in MODES or r.get("lobby_type") not in LOBBIES
                or r.get("radiant_win") is None or (r.get("duration") or 0) < MIN_DURATION
                or rank is None or not lo <= rank <= hi or not valid(a, d)):
            continue
        n += db.execute("INSERT OR IGNORE INTO partidas VALUES (?,?,?,?,?,?)",
                        (r["match_id"], r.get("start_time") or 0, int(r["radiant_win"]), rank,
                         ",".join(map(str, a)), ",".join(map(str, d)))).rowcount
    return n


def rank_range(api, db, account, spread, online):
    """Rango de medallas a usar. Si OpenDota no responde, usa el último conocido."""
    if not account:
        return 10, 89
    key, rt = f"rank_{account}", None
    if online:
        try:
            p = api.get(f"/players/{account}")
            rt = p.get("rank_tier")
            print(f"Cuenta {account} ({(p.get('profile') or {}).get('personaname')}): rank_tier {rt}.")
            if rt:
                meta(db, key, rt)
        except SinRespuesta as e:
            print(f"{e}; uso el último rango conocido.")
    rt = rt or meta(db, key)
    if not rt:
        print("Sin rango conocido: se usan todas las medallas.")
        return 10, 89
    medal = rt // 10
    lo, hi = max(1, medal - spread), min(8, medal + spread)
    print(f"Medallas {lo} a {hi}.")
    return lo * 10, hi * 10 + 9


def collect_sql(api, db, newest, lo, hi, want, days):
    """Por ventanas de IDs con el explorador SQL: 1 llamada trae cientos de partidas ya filtradas."""
    added, k, top = 0, newest // WINDOW, newest // WINDOW
    since = time.time() - days * 86400
    while added < want and top - k < 2000:
        if not db.execute("SELECT 1 FROM ventanas WHERE k=? AND lo=? AND hi=?", (k, lo, hi)).fetchone():
            sql = ("select match_id,start_time,duration,radiant_win,lobby_type,game_mode,avg_rank_tier,radiant_team,dire_team "
                   f"from public_matches where match_id>={k * WINDOW} and match_id<{(k + 1) * WINDOW} "
                   f"and game_mode=22 and avg_rank_tier between {lo} and {hi}")
            res = api.get("/explorer?sql=" + urllib.parse.quote(sql), tries=2)
            rows = res.get("rows") if isinstance(res, dict) else None
            if rows is None or res.get("err"):
                raise SinRespuesta(f"la consulta SQL falló ({str((res or {}).get('err'))[:120]})")
            added += store(db, rows, lo, hi)
            if k < top:  # la ventana más reciente todavía se está llenando
                db.execute("INSERT OR IGNORE INTO ventanas VALUES (?,?,?)", (k, lo, hi))
            db.commit()
            if (top - k) % 20 == 0:
                print(f"  {added} partidas nuevas", flush=True)
            if rows and max(r.get("start_time") or 0 for r in rows) < since:
                break
        k -= 1
    return added


def collect_pages(api, db, lo, hi, want):
    """Plan B: páginas de 100 partidas de todos los modos; se guardan solo las All Pick."""
    oldest, newest = db.execute("SELECT MIN(id), MAX(id) FROM partidas").fetchone()
    added, seen, before = 0, 0, None
    while added < want:
        q = f"/publicMatches?min_rank={lo}&max_rank={hi}" + (f"&less_than_match_id={before}" if before else "")
        rows = api.get(q)
        if not rows:
            break
        seen += len(rows)
        added += store(db, rows, lo, hi)
        db.commit()
        before = min(r["match_id"] for r in rows)
        if seen % 5000 == 0:
            print(f"  {added} All Pick nuevas de {seen} revisadas", flush=True)
        if newest and oldest < before <= newest:
            before = oldest  # lo de en medio ya está: sigue hacia atrás desde la más vieja
    return added


def collect(api, db, lo, hi, want, days):
    before = db.execute("SELECT COUNT(*) FROM partidas").fetchone()[0]
    try:
        newest = max(r["match_id"] for r in api.get("/publicMatches"))
        try:
            collect_sql(api, db, newest, lo, hi, want, days)
        except SinRespuesta as e:
            print(f"\n  {e}. Sigo por páginas (más lento).")
            collect_pages(api, db, lo, hi, want)
    except SinRespuesta as e:
        print(f"\n  {e}. Se entrena con lo guardado; la próxima corrida sigue descargando.")
    n = db.execute("SELECT COUNT(*) FROM partidas").fetchone()[0] - before
    print(f"\nDescargadas {n} partidas All Pick nuevas.")


def patch_start(api, db, online):
    if online:
        try:
            p = api.get("/constants/patch", tries=1)[-1]
            meta(db, "patch", [p["name"], int(datetime.fromisoformat(p["date"].replace("Z", "+00:00")).timestamp())])
        except (SinRespuesta, KeyError, IndexError, ValueError, TypeError):
            pass
    return meta(db, "patch") or ["", 0]


def features(rows, heroes, pair_scale, ally_scale=0):
    """Columnas: un peso por héroe (+Radiant, -Dire), uno por cada pareja enfrentada y uno por cada pareja de aliados."""
    import numpy as np
    from scipy.sparse import csr_matrix
    n = len(heroes)
    idx = np.zeros(max(heroes) + 1, dtype=np.int64)
    idx[heroes] = np.arange(n)
    A = idx[np.array([r[2] for r in rows])]
    D = idx[np.array([r[3] for r in rows])]
    m = len(rows)
    ro = np.arange(m)
    ri, ci = [np.repeat(ro, 5), np.repeat(ro, 5)], [A.ravel(), D.ravel()]
    va = [np.ones(5 * m), -np.ones(5 * m)]
    if pair_scale:
        x, z = np.repeat(A, 5, axis=1).ravel(), np.tile(D, (1, 5)).ravel()
        ri.append(np.repeat(ro, 25))
        ci.append(n + np.minimum(x, z) * n + np.maximum(x, z))
        va.append(np.where(x < z, pair_scale, -pair_scale))
    if ally_scale:
        i, j = np.triu_indices(5, 1)  # las 10 parejas de cada equipo
        for T, sg in ((A, ally_scale), (D, -ally_scale)):
            x, z = T[:, i].ravel(), T[:, j].ravel()
            ri.append(np.repeat(ro, 10))
            ci.append(n + n * n + np.minimum(x, z) * n + np.maximum(x, z))
            va.append(np.full(10 * m, float(sg)))
    return csr_matrix((np.concatenate(va), (np.concatenate(ri), np.concatenate(ci))), shape=(m, n + 2 * n * n))


def train(rows):
    """rows de vieja a nueva: 80% entrena, 10% elige la configuración, 10% mide sin haber sido usado."""
    import numpy as np
    from sklearn.linear_model import LogisticRegression
    from sklearn.metrics import log_loss

    heroes = sorted({h for r in rows for h in r[2] + r[3]})
    n = len(heroes)
    y = np.array([r[1] for r in rows])
    c1, c2 = int(len(rows) * .8), int(len(rows) * .9)
    # scikit-learn 1.10 cambió el nombre del parámetro: alpha = 1/C
    reg = (lambda C: {"alpha": 1 / C}) if "alpha" in LogisticRegression().get_params() else (lambda C: {"C": C})
    fit = lambda X, t, C: LogisticRegression(max_iter=1000, **reg(C)).fit(X, t)
    best = None
    for scale in (0, .15, .3, .5):
        X = features(rows, heroes, scale)
        for C in (.003, .01, .03, .1, .3):
            m = fit(X[:c1], y[:c1], C)
            loss = log_loss(y[c1:c2], m.predict_proba(X[c1:c2])[:, 1], labels=[0, 1])
            if best is None or loss < best[0]:
                best = (loss, scale, C)
    sin, scale, C = best
    # Aliados: solo se usan si así predice mejor las partidas apartadas para elegir
    ally = 0
    for s in (.15, .3, .5):
        X = features(rows, heroes, scale, s)
        for c in (C / 3, C, C * 3):
            loss = log_loss(y[c1:c2], fit(X[:c1], y[:c1], c).predict_proba(X[c1:c2])[:, 1], labels=[0, 1])
            if loss < min(best[0], sin - .0001):  # menos que eso es ruido
                best, ally = (loss, scale, c), s
    C = best[2]
    print(f"Parejas de aliados: ayudan a predecir (error {sin:.5f} sin ellas, {best[0]:.5f} con ellas)." if ally else
          "Parejas de aliados: con estas partidas no mejoran la predicción, así que no se usan.", flush=True)
    X = features(rows, heroes, scale, ally)
    p = fit(X[:c2], y[:c2], C).predict_proba(X[c2:])[:, 1]
    test, prior = y[c2:], y[:c2].mean()
    acc = float(((p > .5) == test).mean())
    base = float(((prior > .5) == test).mean())
    loss = float(log_loss(test, p, labels=[0, 1]))
    loss0 = float(log_loss(test, np.full(len(test), prior), labels=[0, 1]))
    m = fit(X, y, C)
    w = m.coef_[0]
    def parejas(start, sc):
        out = {}
        for i in range(n if sc else 0):
            for j in range(i + 1, n):
                v = float(w[start + i * n + j]) * sc
                if abs(v) >= .004:
                    out[f"{heroes[i]}_{heroes[j]}"] = round(v, 4)
        return out
    pair, amigos = parejas(n, scale), parejas(n + n * n, ally)
    return {"v": 2, "intercept": round(float(m.intercept_[0]), 4),
            "hero": {str(h): round(float(w[i]), 4) for i, h in enumerate(heroes)}, "pair": pair, "ally": amigos,
            "test_accuracy": round(acc, 4), "test_baseline": round(base, 4), "test_matches": len(test),
            "useful": loss < loss0, "C": C, "pair_scale": scale, "ally_scale": ally}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--account", default="", help="ID de cuenta de Dota (Steam32); vacío = todos los rangos")
    ap.add_argument("--out", default="model.json")
    ap.add_argument("--db", default="partidas.db")
    ap.add_argument("--new", type=int, default=60000, help="máximo de partidas nuevas por corrida (0 = no descargar)")
    ap.add_argument("--max-calls", type=int, default=600, help="máximo de llamadas a OpenDota por corrida")
    ap.add_argument("--days", type=int, default=45, help="hasta cuántos días atrás descargar")
    ap.add_argument("--keep", type=int, default=200000, help="partidas que se guardan en la base")
    ap.add_argument("--train-on", type=int, default=100000, help="entrena con las N partidas más recientes")
    ap.add_argument("--spread", type=int, default=1, help="medallas por encima y por debajo de la tuya")
    ap.add_argument("--key", default=os.environ.get("OPENDOTA_KEY"), help="API key opcional de OpenDota")
    ap.add_argument("--delay", type=float, default=1.1)
    a = ap.parse_args()

    db, online = open_db(a.db), a.new > 0
    api = Api(a.key, a.max_calls, a.delay)
    lo, hi = rank_range(api, db, a.account, a.spread, online)
    patch, since = patch_start(api, db, online)
    if online:
        collect(api, db, lo, hi, a.new, a.days)
        db.execute("DELETE FROM partidas WHERE id NOT IN (SELECT id FROM partidas ORDER BY id DESC LIMIT ?)", (a.keep,))
        db.commit()

    q = "SELECT id,w,a,d,t FROM partidas WHERE r BETWEEN ? AND ? ORDER BY id DESC LIMIT ?"
    rows = [(i, w, team(x), team(z), t) for i, w, x, z, t in db.execute(q, (lo, hi, a.train_on))][::-1]
    cur = [r for r in rows if r[4] >= since]
    only_patch = bool(since) and len(cur) >= 8000
    if only_patch:
        rows = cur
    if len(rows) < MIN_MATCHES:
        sys.exit(f"Hay {len(rows)} partidas All Pick y hacen falta {MIN_MATCHES}. Lo descargado queda guardado: "
                 "la próxima corrida sigue sumando. Mientras tanto la página usa los winrates de OpenDota.")
    print(f"Entrenando con {len(rows)} partidas" + (f" del parche {patch}" if only_patch else "") + "…", flush=True)
    model = train(rows)
    model.update(trained_at=datetime.now(timezone.utc).isoformat(timespec="minutes"), matches=len(rows),
                 min_rank=lo, max_rank=hi, patch=patch if only_patch else "")
    tmp = a.out + ".tmp"
    with open(tmp, "w") as f:
        json.dump(model, f, separators=(",", ":"))
    os.chmod(tmp, 0o644)
    os.replace(tmp, a.out)
    print(f"Listo: {a.out}. Acierto en {model['test_matches']} partidas no vistas: {model['test_accuracy']:.1%} "
          f"(sin mirar el draft: {model['test_baseline']:.1%}).")
    if not model["useful"]:
        print("Aviso: con estos datos el draft todavía no predice mejor que no mirarlo.")


if __name__ == "__main__":
    main()
