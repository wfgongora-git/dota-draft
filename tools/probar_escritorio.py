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

def tamanos():
    """La ventana real en varios tamaños: que nada se salga y que se vea la barra de título. Las fotos van en el registro."""
    import base64, ctypes, cv2, mss, numpy as np
    from ctypes import wintypes as W
    U, E = ctypes.windll.user32, W.RECT()
    lista = []

    @ctypes.WINFUNCTYPE(W.BOOL, W.HWND, W.LPARAM)
    def mira(h, _):
        t = ctypes.create_unicode_buffer(200)
        U.GetWindowTextW(h, t, 200)
        if U.IsWindowVisible(h) and "Draftor" in t.value:
            lista.append((h, t.value))
        return True
    U.EnumWindows(mira, 0)
    assert lista, "no encontré la ventana de Draftor"
    h = lista[0][0]
    print("VENTANAS:", [t for _, t in lista], "pantalla", U.GetSystemMetrics(0), U.GetSystemMetrics(1))

    def foto(n):
        U.SetForegroundWindow(h)
        time.sleep(3)
        U.GetWindowRect(h, ctypes.byref(E))
        with mss.mss() as s:
            m = s.monitors[1]
            x, y, x2, y2 = max(0, E.left), max(0, E.top), min(m["width"], E.right), min(m["height"], E.bottom)
            f = np.array(s.grab({"left": x, "top": y, "width": x2 - x, "height": y2 - y}))[:, :, :3]
        d = base64.b64encode(cv2.imencode(".jpg", f, [cv2.IMWRITE_JPEG_QUALITY, 55])[1]).decode()
        c = [int(v) for v in f[16 if n != "maximizada" else 4, f.shape[1] // 2]]
        assert max(c) < 90, f"la barra de título salió clara: {c}"
        print("TAMANO", n, c, (E.left, E.top, E.right, E.bottom))
        for i in range(0, len(d), 20000):
            print(f"@{n}@{d[i:i + 20000]}", flush=True)

    def tecla(c):
        U.SetForegroundWindow(h)
        time.sleep(.5)
        U.keybd_event(ord(c), 0, 0, 0)
        U.keybd_event(ord(c), 0, 2, 0)
    foto("de-fabrica")
    subprocess.run(["powershell", "-Command", "Set-DisplayResolution -Width 1920 -Height 1080 -Force"], timeout=60)
    time.sleep(3)
    for n, c, w, a in (("1440x900", "1", 1440, 900), ("1366x728", "2", 1366, 728), ("1024x700", "5", 1024, 700)):
        U.MoveWindow(h, 20, 20, w, a, True)
        tecla(c)
        foto(n)
    U.ShowWindow(h, 3)
    tecla("4")
    foto("maximizada")


if "--ventana" in sys.argv:
    if WIN:  # como quien ya usaba una versión anterior: la ventana ya tiene sus preferencias, con la barra clara
        sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        import escritorio
        subprocess.Popen([escritorio.navegador(), "--app=about:blank", "--user-data-dir=" + os.path.join(D, "ventana"), "--no-first-run"])
        time.sleep(8)
        subprocess.run(["taskkill", "/IM", "msedge.exe"])
        time.sleep(5)
        print("preferencias de antes:", os.path.getsize(os.path.join(D, "ventana", "Default", "Preferences")))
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
    if WIN:
        tamanos()
    subprocess.run(["taskkill", "/IM", "msedge.exe"] if WIN else ["pkill", "-f", "user-data-dir=" + D])
    app.wait(60)
    print("bien: al cerrar la ventana termina el programa")
