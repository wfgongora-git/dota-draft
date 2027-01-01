"""Programa de escritorio: Steam, configuración y servidor local."""
import json, os, sys, threading, time, urllib.error, urllib.request
import pytest
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import escritorio as E
import gsi_server as G


def escribe(p, t):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(t, encoding="utf-8")


@pytest.fixture
def steam(tmp_path):
    c, otro = tmp_path / "Steam", tmp_path / "disco D"
    escribe(c / "config/loginusers.vdf", '"users"\n{\n"76561197960265729"\n{\n"PersonaName" "Viejo"\n"MostRecent" "0"\n"Timestamp" "9"\n}\n'
            '"76561197960266728"\n{\n"PersonaName" "Ñato \\"pro\\" {x}"\n"MostRecent" "1"\n"Timestamp" "5"\n}\n}')
    escribe(c / "steamapps/libraryfolders.vdf", '"libraryfolders" { "0" { "path" "%s" } "1" { "path" "%s" } }' %
            tuple(str(p).replace("\\", "\\\\") for p in (c, otro)))
    escribe(otro / "steamapps/common/dota 2 beta/game/dota/gameinfo.gi", "")
    return str(c), otro


def test_cuentas_y_dota(steam):
    c, otro = steam
    assert E.cuentas_steam([c]) == [{"id": "1000", "nombre": 'Ñato "pro" {x}'}, {"id": "1", "nombre": "Viejo"}]
    d = E.carpeta_dota([c])
    assert os.path.samefile(d, otro / "steamapps/common/dota 2 beta/game/dota")
    assert E.carpeta_dota([]) is None and E.cuentas_steam(["/no/existe"]) == []
    assert not E.cfg_al_dia(d, "t")
    E.conecta_dota(d, "t")
    assert E.cfg_al_dia(d, "t") and not E.cfg_al_dia(d, "otro")
    v = E.vdf(E.texto_cfg("t"))["dota-draft-escritorio"]
    assert v["auth"]["token"] == "t" and v["uri"].endswith("/gsi") and v["data"]["abilities"] == "1"


def test_dota_movido_de_disco(steam, tmp_path):
    """En el disco viejo quedó la carpeta con un .cfg, pero Dota está en el otro."""
    c, otro = steam
    resto = tmp_path / "Steam/steamapps/common/dota 2 beta/game/dota"
    E.conecta_dota(str(resto), "t")
    bueno = otro / "steamapps/common/dota 2 beta/game/dota"
    assert os.path.samefile(E.carpeta_dota([c]), bueno)
    assert not E.cfg_al_dia(E.carpeta_dota([c]), "t")  # lo del disco viejo no cuenta como conectado
    (bueno / "gameinfo.gi").unlink()
    assert E.carpeta_dota([c]) is None
    escribe(otro / "steamapps/appmanifest_570.acf", "")
    assert os.path.samefile(E.carpeta_dota([c]), bueno)


def test_opcion_de_lanzamiento(steam, tmp_path):
    c = steam[0]
    assert not E.opcion_lanzamiento([c], "1000")
    escribe(tmp_path / "Steam/userdata/1000/config/localconfig.vdf",
            '"UserLocalConfigStore" { "Software" { "Valve" { "Steam" { "apps" { "570" { "LaunchOptions" "-novid -gamestateintegration" } } } } } }')
    assert E.opcion_lanzamiento([c], "1000") and not E.opcion_lanzamiento([c], None)


def test_id_cuenta():
    assert E.id_cuenta(" 123456789 ") == E.id_cuenta("https://www.opendota.com/players/123456789") == "123456789"
    assert E.id_cuenta("https://steamcommunity.com/profiles/76561197960266728/") == "1000"
    assert [E.id_cuenta(x) for x in ("", None, "0", "hola", "99999999999", "-5")] == [None] * 6


@pytest.fixture
def app(tmp_path, monkeypatch):
    monkeypatch.setattr(E, "DATOS", str(tmp_path))
    monkeypatch.setattr(E, "PUERTO", 38571)
    monkeypatch.setattr(E, "URL", "http://127.0.0.1:38571")
    monkeypatch.setattr(E, "carpetas_steam", lambda: [])
    a = E.App(E.Config(str(tmp_path / "config.json")))
    monkeypatch.setattr(E.Manejador, "app", a)
    monkeypatch.setattr(G, "TOKEN", a.cfg["token"])
    G.STATE.clear()
    s = E.Servidor(("127.0.0.1", 38571), E.Manejador)
    threading.Thread(target=s.serve_forever, daemon=True).start()
    yield a
    s.shutdown(); s.server_close(); G.STATE.clear()


def pide(ruta, d=None, **h):
    r = urllib.request.Request("http://127.0.0.1:38571" + ruta, data=None if d is None else json.dumps(d).encode(),
                               headers={"Content-Type": "application/json", **h})
    try:
        with urllib.request.urlopen(r) as x:
            return x.status, x.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()


def test_servidor(app, tmp_path):
    assert pide("/")[1].index("app/escritorio.js") < pide("/")[1].index("<script src=\"js/")
    assert pide("/amenazas.json")[0] == 200 and pide("/model.json")[0] == 404
    for r in ("/config.json.tmp", "/../escritorio.py", "/historial.db"):
        assert pide(r)[0] == 404
    assert json.loads(pide("/app/estado")[1])["modelo"] == -1 and json.loads(pide("/app/estado?p=1")[1])["modelo"] is None  # ventana vieja
    assert app.cfg["token"] not in pide("/app/estado")[1]
    # ni otra web ni un nombre que apunte a este equipo
    assert pide("/app/cuenta", {"id": "5"}, Origin="https://malo.com")[0] == 403
    assert pide("/app/estado", Host="malo.com:38571")[0] == 403
    assert pide("/app/cuenta", {"id": "hola"})[0] == 400 and app.cfg["cuenta"] is None
    assert pide("/app/cuenta", {"id": "76561197960266728"})[0] == 200
    assert E.Config(str(tmp_path / "config.json"))["cuenta"] == "1000"
    assert json.loads(pide("/config.json")[1]) == {"account": "1000"}
    assert pide("/app/dota", {})[0] == 404
    assert pide("/gsi", {"auth": {"token": "x"}})[0] == 403


def test_entrena_solo_fuera_de_partida(app, monkeypatch, tmp_path):
    class P:
        returncode = None
        def poll(self): return self.returncode
        def terminate(self): self.returncode = -15
        def wait(self, t): pass
    hechas = []
    monkeypatch.setattr(E, "lanza", lambda k, *a, **o: hechas.append(k) or P())
    app.revisa_tareas()
    assert hechas == []                       # sin cuenta elegida todavía no
    app.cfg.pon(cuenta="7")
    app.revisa_tareas()
    assert hechas == ["entrenar"]
    juego = lambda e: G.on_game({"map": {"game_state": e, "matchid": "1"}, "player": {"team_name": "dire"}}, time.time())
    juego(G.LIVE)
    app.revisa_tareas(); app.revisa_tareas()
    assert app.tarea is None and hechas == ["entrenar"]   # se detiene al jugar
    juego(G.POST)
    app.revisa_tareas()
    assert hechas == ["entrenar"] * 2         # y sigue al terminar
    for f in ("model.json", "partidas.db"):
        (tmp_path / f).write_text("{}")
    app.tarea[1].returncode = 0
    app.revisa_tareas()
    assert app.cfg["modelo_de"] == "7" and hechas[-1] == "habilidades"
    app.cfg.pon(cuenta="8")                   # otra cuenta: otro rango
    app.tarea[1].returncode = 0
    app.revisa_tareas()
    app.cfg.pon(intento={})
    app.tarea = None
    app.revisa_tareas()
    assert hechas[-1] == "entrenar"


def test_color_de_la_barra(tmp_path):
    f = tmp_path / "Default/Preferences"
    E.pinta_barra(str(tmp_path))
    assert json.loads(f.read_text())["browser"]["theme"]["color_scheme2"] == 2
    escribe(f, '{"browser":{"theme":{"color_scheme":0,"otro":1},"ventana":{"x":5}},"voz":"Ñ"}')
    E.pinta_barra(str(tmp_path))
    d = json.loads(f.read_text(encoding="utf-8"))
    assert d["voz"] == "Ñ" and d["browser"]["ventana"] == {"x": 5}
    assert d["browser"]["theme"]["otro"] == 1 and d["browser"]["theme"]["color_scheme"] == 2
    escribe(f, "{roto")
    E.pinta_barra(str(tmp_path))  # no se cae ni lo pisa
    assert f.read_text() == "{roto"


def test_pagina_en_partes(app):
    """Los archivos de la página salen, y nada más que ellos."""
    import re
    h = pide("/")[1]
    js = re.findall(r'src="(js/[a-z]+\.js)"', h)
    assert len(js) == 12 and all(pide("/" + j)[0] == 200 for j in js) and pide("/estilo.css")[0] == 200
    for r in ("/js/../escritorio.js", "/js/nada.js", "/assets/draftor/heroes/../18.webp", "/assets/draftor/heroes/99999.webp",
              "/assets/draftor/overlay/18.png", "/assets/draftor/heroes/%2e%2e/18.webp"):
        assert pide(r)[0] == 404
    assert "window.RETRATOS=[" in pide("/app/escritorio.js")[1]


def test_overlay_desde_ajustes(app, monkeypatch, tmp_path):
    e = json.loads(pide("/app/overlay")[1])
    assert e["opacidad"] == 85 and e["filas"][0][0] == "Ejemplo de Draftor" and len(e["filas"]) > 2
    for mala in (10, 101, "50", True, None):
        assert pide("/app/overlay", {"opacidad": mala})[0] == 400
    vistas = []
    monkeypatch.setattr(app, "piezas_vivas", lambda: ["overlay"])
    monkeypatch.setattr(E, "lanza", lambda *a, **k: vistas.append((a, (tmp_path / "overlay.json").exists())) or FalsoProceso())
    monkeypatch.setattr(E, "en_datos", lambda *p: str(tmp_path.joinpath(*p)))
    (tmp_path / "overlay.json").write_text("{}")
    assert pide("/app/overlay", {"opacidad": 60})[0] == 200 and vistas[-1][0][-1] == "0.6" and vistas[-1][1]
    assert pide("/app/overlay", {"restaurar": True})[0] == 200 and vistas[-1] == (vistas[-1][0], False) and vistas[-1][0][-1] == "0.85"
    assert json.loads(pide("/app/estado?p=1")[1])["vivas"] == {"overlay": True}
    assert pide("/app/abrir", {"pieza": "entrenar"})[0] == 400


class FalsoProceso:
    def poll(self):
        return None

    def terminate(self):
        pass

    wait = lambda self, s=None: 0


def test_celular(app, monkeypatch):
    import http.client
    monkeypatch.setattr(E, "direcciones", lambda: [{"ip": "192.168.1.5", "nombre": "Wi-Fi"}])

    def cel(ruta, metodo="GET", galleta=None):
        c = http.client.HTTPConnection("127.0.0.1", 38572, timeout=5)
        c.request(metodo, ruta, body="{}" if metodo == "POST" else None, headers={"Content-Type": "application/json", **({"Cookie": galleta} if galleta else {})})
        r = c.getresponse()
        return r.status, r.read().decode(), r.headers
    assert not app.cfg["celular"] and json.loads(pide("/app/celular")[1]) == {"on": False, "direcciones": [], "visto": None, "windows": E.WIN}
    with pytest.raises(OSError):  # apagado de fábrica: nadie escucha
        cel("/")
    e = json.loads(pide("/app/celular", {"on": True})[1])
    try:
        clave = app.cfg["clave_celular"]
        assert e["on"] and e["direcciones"][0]["url"] == "http://192.168.1.5:38572/" and e["direcciones"][0]["qr"]["lado"] > 30 and app.cfg["celular"]
        assert clave not in pide("/app/estado")[1]
        # sin clave, o con otra, no se ve nada
        assert cel("/")[0] == cel("/?k=mala")[0] == cel("/gsi/state")[0] == cel("/js/gsi.js", galleta="draftor=mala")[0] == cel("/gsi/state?k=" + clave)[0] == 403
        assert json.loads(pide("/app/celular")[1])["visto"] is None
        s, _, h = cel("/?k=" + clave)
        assert s == 303 and h["Location"] == "/" and "HttpOnly" in h["Set-Cookie"]
        g = h["Set-Cookie"].split(";")[0]
        antes = app.vista = 5.0
        assert "app/celular.js" in cel("/", galleta=g)[1] and "window.CELULAR=" in cel("/app/celular.js", galleta=g)[1]
        assert pide("/app/espejo", {"st": {"a": [1]}})[0] == 200
        d = json.loads(cel("/gsi/state", galleta="otra=1; " + g)[1])
        assert d["espejo"] == {"st": {"a": [1]}} and app.cfg["token"] not in json.dumps(d)
        # solo mirar: ni cambiar, ni cerrar el programa, ni la clave de Dota, ni darle vida a la ventana
        for r in ("/app/cierra", "/app/cuenta", "/app/celular", "/gsi/vista", "/gsi/forget", "/gsi"):
            assert cel(r, "POST", g)[0] == 403
        for r in ("/" + E.CFG_DOTA, "/app/estado", "/app/celular", "/app/escritorio.js", "/../config.json"):
            assert cel(r, galleta=g)[0] == 404
        assert app.vista == antes and app.cerrada == 0 and json.loads(pide("/app/celular")[1])["visto"] == 0
        pide("/app/celular", {"clave": True})
        assert cel("/", galleta=g)[0] == 403
        monkeypatch.setattr(E, "de_la_red", lambda ip: False)
        assert cel("/?k=" + app.cfg["clave_celular"])[0] == 403
    finally:
        assert json.loads(pide("/app/celular", {"on": False})[1])["on"] is False
    assert app.celular is None and not app.cfg["celular"] and pide("/app/celular", {"x": 1})[0] == 400


def test_de_la_red():
    assert all(map(E.de_la_red, ("192.168.1.2", "10.0.0.4", "172.20.1.1", "100.101.1.1", "127.0.0.1")))
    assert not any(map(E.de_la_red, ("8.8.8.8", "169.254.3.3", "0.0.0.0", "172.32.0.1", "::1", "")))
    assert all(E.RARAS.search(n) for n in ("vEthernet (WSL)", "VirtualBox Host-Only", "NordLynx", "Tailscale")) and not E.RARAS.search("Wi-Fi")
    assert isinstance(E.direcciones(), list)
