#!/usr/bin/env python3
"""Prueba el programa ya empaquetado, con internet:  python tools/probar_escritorio.py dist/Draftor/Draftor[.exe] [--ventana foto.png]"""
import json, os, subprocess, sys, tempfile, time, urllib.request

exe, URL, WIN = os.path.abspath(sys.argv[1]), "http://127.0.0.1:38570", sys.platform == "win32"
D = tempfile.mkdtemp()
env = {**os.environ, "DOTA_DRAFT_DATOS": D}


def pide(ruta, d=None):
    r = urllib.request.Request(URL + ruta, data=None if d is None else json.dumps(d).encode(), headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(r, timeout=20) as x:
        b = x.read()
        return json.loads(b) if "json" in x.headers["Content-Type"] else b.decode()


def espera(f, seg, que):
    fin = time.time() + seg
    while time.time() < fin:
        try:
            v = f()
            if v:
                print("bien:", que, flush=True)
                return v
        except (OSError, ValueError):
            pass
        time.sleep(1)
    for f in os.listdir(os.path.join(D, "registros")) if os.path.isdir(os.path.join(D, "registros")) else []:
        print("=====", f, "\n", registro(f[:-4])[-3000:])
    sys.exit("FALLÓ: " + que)


def registro(n):
    try:
        with open(os.path.join(D, "registros", n + ".log"), encoding="utf-8") as f:
            return f.read()
    except OSError:
        return ""


app = subprocess.Popen([exe, "--sin-ventana"], env=env)
espera(lambda: "app/escritorio.js" in pide("/"), 60, "la página")
espera(lambda: "listo:" in registro("lector"), 240, "el lector, con los retratos descargados")
if WIN:
    espera(lambda: "Overlay listo" in registro("overlay"), 60, "el overlay")
    import base64, cv2, mss, numpy as np  # «Probar overlay»: tiene que verse algo nuevo en la pantalla
    with mss.mss() as s:
        foto = lambda: np.array(s.grab(s.monitors[1]))[:, :, :3]
        antes, visto = foto(), []

        def cambio():
            f = foto()
            m = (cv2.absdiff(f, antes).max(2) > 40).astype(np.uint8)
            visto[:] = [f, cv2.boundingRect(m)]
            return int(m.sum()) > 3000
        pide("/gsi/vista", {"prueba": True})
        espera(cambio, 11, "el ejemplo del overlay se ve")
        time.sleep(1); cambio()
        x, y, w, h = visto[1]
        print("OVERLAY:", visto[1], base64.b64encode(cv2.imencode(".jpg", visto[0][y:y + h, x:x + w])[1]).decode()[:60000], flush=True)
        assert "algo falló" not in registro("overlay"), registro("overlay")[-2000:]
tok = json.load(open(os.path.join(D, "config.json")))["token"]
pide("/gsi", {"auth": {"token": tok}, "map": {"game_state": "DOTA_GAMERULES_STATE_GAME_IN_PROGRESS", "matchid": "1", "clock_time": 60},
              "player": {"team_name": "radiant"}, "hero": {"id": 1}})
assert pide("/gsi/state")["connected"] and pide("/app/estado")["partida"]
print("bien: recibe a Dota")
app.kill()
app.wait()
espera(lambda: not os.path.exists(os.path.join(D, "nada")) and time.sleep(4) is None, 9, "se cierra")

db, m, h = (os.path.join(D, x) for x in ("partidas.db", "model.json", "habilidades.json"))
subprocess.run([exe, "entrenar", "--db", db, "--out", m, "--new", "4000", "--max-calls", "120"], env=env, timeout=900)
espera(lambda: json.load(open(m))["matches"] >= 3000, 1, "entrena el modelo")
subprocess.run([exe, "habilidades", "--partidas", db, "--db", os.path.join(D, "h.db"), "--out", h, "--new", "3"], env=env, timeout=300)
espera(lambda: json.load(open(h, encoding="utf-8"))["partidas"] >= 1, 1, "aprende el orden de habilidades")

if "--ventana" in sys.argv:
    app = subprocess.Popen([exe], env=env)
    espera(lambda: pide("/app/estado"), 60, "abre con ventana")
    time.sleep(25)
    import mss, mss.tools
    with mss.mss() as s:
        f = s.grab(s.monitors[1])
        mss.tools.to_png(f.rgb, f.size, output=sys.argv[sys.argv.index("--ventana") + 1])
    import base64, cv2, numpy as np  # la foto también va en el registro, en pequeño
    i = cv2.resize(np.array(f)[:, :, :3], (1000, round(1000 * f.height / f.width)), interpolation=cv2.INTER_AREA)
    print("FOTO:" + base64.b64encode(cv2.imencode(".jpg", i, [cv2.IMWRITE_JPEG_QUALITY, 60])[1]).decode(), flush=True)
    assert i.std() > 5, "la ventana salió en negro"
    subprocess.run(["taskkill", "/IM", "msedge.exe"] if WIN else ["pkill", "-f", "user-data-dir=" + D])
    app.wait(60)
    print("bien: al cerrar la ventana termina el programa")
