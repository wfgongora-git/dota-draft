#!/usr/bin/env python3
"""Draftor como programa de escritorio: todo en el mismo PC, sin servidor aparte.

Junta lo que instalar.sh reparte entre nginx, systemd y cron:
  - sirve la página y recibe a Dota, solo dentro de este equipo (127.0.0.1);
  - si se enciende «Ver en el celular», la muestra también en la red de la casa, solo para mirar y con clave;
  - abre la página en su propia ventana (Edge o Chrome) y se cierra con ella;
  - enciende el lector de pantalla y el overlay;
  - entrena el modelo en segundo plano una vez al día, nunca durante una partida.

La página, el receptor, el lector, el overlay y el entrenamiento son los mismos archivos del servidor.
"""
import hmac, html, ipaddress, json, os, re, secrets, shutil, socket, subprocess, sys, threading, time, webbrowser

import gsi_server as G

VERSION = "2.1.0"
NOMBRE = "DotaDraft"  # carpeta de los datos: se queda con el nombre viejo para no perder la cuenta ni el historial
PUERTO = 38570  # fijo: Dota y lo que guarda la página dependen de esta dirección
URL = f"http://127.0.0.1:{PUERTO}"
WIN = sys.platform == "win32"
RES = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
DATOS = os.environ.get("DOTA_DRAFT_DATOS") or os.path.join(
    os.environ.get("LOCALAPPDATA") or os.environ.get("XDG_DATA_HOME") or os.path.expanduser("~/.local/share"), NOMBRE)
CFG_DOTA = "gamestate_integration_draft.cfg"
DIA = 86400
en_datos = lambda *p: os.path.join(DATOS, *p)


# --- Configuración ---
class Config:
    """Lo que se recuerda entre una vez y otra. cuenta None = todavía no se sabe."""

    def __init__(self, ruta):
        self.ruta, self.lock = ruta, threading.Lock()
        self.d = {"cuenta": None, "token": secrets.token_hex(18), "guia": True, "modelo_de": None, "intento": {}, "opacidad": 85,
                  "celular": False, "clave_celular": ""}
        try:
            with open(ruta, encoding="utf-8") as f:
                self.d.update(json.load(f))
        except (OSError, ValueError):
            pass
        self.pon()

    def __getitem__(self, k):
        return self.d[k]

    def pon(self, **nuevo):
        with self.lock:
            self.d.update(nuevo)
            with open(self.ruta + ".tmp", "w", encoding="utf-8") as f:
                json.dump(self.d, f)
            os.replace(self.ruta + ".tmp", self.ruta)


def id_cuenta(v):
    """ID de Dota a partir de lo que peguen: el ID, el SteamID64 o el enlace del perfil. None si no sirve."""
    v = str(v or "").strip()
    largo = re.search(r"7656\d{13}", v)
    if largo:
        n = int(largo[0]) - 76561197960265728
    else:
        m = re.fullmatch(r"\d{1,10}", v) or re.search(r"players/(\d{1,10})(?!\d)", v)
        n = int(m[1] if m.re.groups else m[0]) if m else 0
    return str(n) if 0 < n < 2 ** 32 else None


# --- Red de la casa: qué direcciones tiene este PC, para el código QR ---
# Redes que crean otros programas (máquinas virtuales, VPN): un celular casi nunca llega por ahí, así que van al final
RARAS = re.compile(r"virtual|vethernet|vmware|vbox|wsl|docker|^br-|^veth|virbr|hyper-v|vpn|^tun|^tap|^wg|wireguard|nordlynx|tailscale|zerotier|hamachi|radmin|loopback|bluetooth", re.I)


def de_la_red(ip):
    """Si es una dirección de casa u oficina (o de Tailscale), y no de internet."""
    try:
        a = ipaddress.IPv4Address(ip)
    except ValueError:
        return False
    return (a.is_private or a in ipaddress.IPv4Network("100.64.0.0/10")) and not (a.is_link_local or a.is_unspecified)


def direcciones():
    """[{ip, nombre}] de este PC, primero la que usa para salir a internet."""
    import psutil
    sale = None
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
        try:
            s.connect(("192.0.2.1", 9))  # no envía nada: solo pregunta por dónde saldría
            sale = s.getsockname()[0]
        except OSError:
            pass
    vivas = {k for k, v in psutil.net_if_stats().items() if v.isup}
    l = [(bool(RARAS.search(n)), a.address != sale, n, a.address) for n, d in psutil.net_if_addrs().items() if n in vivas
         for a in d if a.family == socket.AF_INET and de_la_red(a.address) and not a.address.startswith("127.")]
    return [{"ip": ip, "nombre": n} for _, _, n, ip in sorted(l)]


def qr(texto):
    """El código como trazo de SVG, y cuántos cuadros tiene de lado (con el borde blanco que necesita la cámara)."""
    import segno
    m = [list(f) for f in segno.make(texto, error="m", micro=False).matrix_iter(border=4)]
    return {"lado": len(m), "d": "".join(f"M{x} {y}h1v1h-1z" for y, f in enumerate(m) for x, v in enumerate(f) if v)}


def permiso_firewall():
    """Deja entrar por el firewall solo a la red local. Windows pide confirmación. Si antes se canceló su aviso, quedó un
    bloqueo para este programa, y un bloqueo pesa más que un permiso: por eso primero se quita."""
    import ctypes
    exe = sys.executable
    regla = "netsh advfirewall firewall"
    orden_ = (f'/c {regla} delete rule name=all dir=in program="{exe}" & '
              f'{regla} add rule name="Draftor en el celular" dir=in action=allow program="{exe}" protocol=TCP localport={PUERTO + 1} remoteip=localsubnet')
    return ctypes.windll.shell32.ShellExecuteW(None, "runas", "cmd.exe", orden_, None, 0) > 32


# --- Steam: solo se leen archivos de este PC; no se inicia sesión ni se pide contraseña ---
def vdf(texto):
    """Formato de los archivos de Steam: "clave" "valor" o "clave" { ... }. Las claves quedan en minúscula."""
    raiz = {}
    pila, clave = [raiz], None
    for m in re.finditer(r'"((?:\\.|[^"\\])*)"|([{}])', texto):
        if m[2] == "{":
            nuevo = {}
            if clave is not None:
                pila[-1][clave] = nuevo
            pila.append(nuevo)
            clave = None
        elif m[2] == "}":
            if len(pila) > 1:
                pila.pop()
            clave = None
        else:
            v = re.sub(r"\\(.)", r"\1", m[1])
            if clave is None:
                clave = v.lower()
            else:
                pila[-1][clave] = v
                clave = None
    return raiz


def lee_vdf(*ruta):
    try:
        with open(os.path.join(*ruta), encoding="utf-8", errors="replace") as f:
            return vdf(f.read())
    except OSError:
        return {}


def dentro(d, *claves):
    for k in claves:
        d = d.get(k) if isinstance(d, dict) else None
    return d if isinstance(d, dict) else {}


def carpetas_steam():
    out = []
    if WIN:
        import winreg
        for raiz, sub, k in ((winreg.HKEY_CURRENT_USER, r"Software\Valve\Steam", "SteamPath"),
                             (winreg.HKEY_LOCAL_MACHINE, r"SOFTWARE\WOW6432Node\Valve\Steam", "InstallPath")):
            try:
                with winreg.OpenKey(raiz, sub) as h:
                    out.append(winreg.QueryValueEx(h, k)[0])
            except OSError:
                pass
        out.append(r"C:\Program Files (x86)\Steam")
    else:
        out = [os.path.expanduser("~/" + p) for p in (".steam/steam", ".local/share/Steam", ".steam/debian-installation",
                                                      ".var/app/com.valvesoftware.Steam/.local/share/Steam",
                                                      "snap/steam/common/.local/share/Steam")]
    vistas = {}
    for p in out:
        if p and os.path.isdir(p):
            vistas.setdefault(os.path.normcase(os.path.realpath(p)), os.path.normpath(p))
    return list(vistas.values())


def cuentas_steam(carpetas):
    """[{id, nombre}] de las cuentas que han entrado a Steam en este PC; primero la más reciente."""
    out = {}
    for c in carpetas:
        for sid, u in dentro(lee_vdf(c, "config", "loginusers.vdf"), "users").items():
            i = id_cuenta(sid)
            if i and isinstance(u, dict) and i not in out:
                t = str(u.get("timestamp") or "0")
                out[i] = (u.get("mostrecent") == "1", int(t) if t.isdigit() else 0, str(u.get("personaname") or i))
    return [{"id": i, "nombre": v[2]} for i, v in sorted(out.items(), key=lambda x: x[1][:2], reverse=True)]


def carpeta_dota(carpetas):
    """La carpeta game/dota donde Dota está instalado de verdad, en cualquiera de los discos con juegos de Steam.

    Al mover Dota de disco puede quedar en el anterior una carpeta con el mismo nombre y casi vacía: esa no sirve,
    porque Dota no lee nada de ahí. None si no está."""
    mejor, puntos = None, 0
    for c in carpetas:
        libs = dentro(lee_vdf(c, "steamapps", "libraryfolders.vdf"), "libraryfolders").values()
        for b in [c, *(l["path"] for l in libs if isinstance(l, dict) and isinstance(l.get("path"), str))]:
            d = os.path.join(b, "steamapps", "common", "dota 2 beta", "game", "dota")
            # gameinfo.gi viene con el juego; el .acf es la lista de Steam de lo instalado en ese disco
            n = 2 * os.path.isfile(os.path.join(d, "gameinfo.gi")) + os.path.isfile(os.path.join(b, "steamapps", "appmanifest_570.acf"))
            if n > puntos and os.path.isdir(d):
                mejor, puntos = d, n
    return mejor


def opcion_lanzamiento(carpetas, cuenta):
    """Si Dota ya se abre con -gamestateintegration. Steam lo guarda por cuenta, y a veces tarda en escribirlo."""
    for c in carpetas:
        d = dentro(lee_vdf(c, "userdata", cuenta or "0", "config", "localconfig.vdf"),
                   "userlocalconfigstore", "software", "valve", "steam", "apps", "570")
        if "-gamestateintegration" in str(d.get("launchoptions") or "").lower():
            return True
    return False


def texto_cfg(token):
    datos = "".join(f'        "{k}" "1"\n' for k in ("provider", "map", "player", "hero", "items", "abilities", "events"))
    return (f'"dota-draft-escritorio"\n{{\n    "uri" "{URL}/gsi"\n    "timeout" "5.0"\n    "buffer" "0.1"\n    "throttle" "0.5"\n'
            f'    "heartbeat" "10.0"\n    "data"\n    {{\n{datos}    }}\n    "auth"\n    {{\n        "token" "{token}"\n    }}\n}}\n')


def ruta_cfg(dota):
    # Nombre propio: si ya usas la versión de servidor, su archivo sigue funcionando
    return os.path.join(dota, "cfg", "gamestate_integration", "gamestate_integration_draft_escritorio.cfg")


def cfg_al_dia(dota, token):
    try:
        with open(ruta_cfg(dota), encoding="utf-8") as f:
            return f.read() == texto_cfg(token)
    except (OSError, ValueError):
        return False


def conecta_dota(dota, token):
    r = ruta_cfg(dota)
    os.makedirs(os.path.dirname(r), exist_ok=True)
    with open(r, "w", encoding="utf-8", newline="\n") as f:
        f.write(texto_cfg(token))


# --- Las demás piezas corren como procesos aparte: si una falla, el resto sigue ---
def orden(que, *args):
    yo = [sys.executable] if getattr(sys, "frozen", False) else [sys.executable, os.path.abspath(__file__)]
    return [*yo, que, *args]


def lanza(que, *args, lento=False):
    env = {**os.environ, "DOTA_DRAFT_PADRE": str(os.getpid())}
    extra = {}
    if lento:
        env.update({k: "1" for k in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS")})
    if WIN:
        extra["creationflags"] = subprocess.CREATE_NO_WINDOW | (subprocess.IDLE_PRIORITY_CLASS if lento else 0)
    elif lento and shutil.which("nice"):
        return subprocess.Popen(["nice", "-n", "19", *orden(que, *args)], env=env, stdin=subprocess.DEVNULL)
    return subprocess.Popen(orden(que, *args), env=env, stdin=subprocess.DEVNULL, **extra)


def cuida_padre():
    """Si el programa principal se cae, esta pieza también termina."""
    padre = int(os.environ.get("DOTA_DRAFT_PADRE") or 0)
    if not padre:
        return

    def espera():
        if WIN:
            import ctypes
            k = ctypes.WinDLL("kernel32")
            k.OpenProcess.restype = ctypes.c_void_p
            k.WaitForSingleObject.argtypes = [ctypes.c_void_p, ctypes.c_uint32]
            h = k.OpenProcess(0x100000, False, padre)
            if h:
                k.WaitForSingleObject(h, 0xFFFFFFFF)
        else:
            while os.getppid() == padre:
                time.sleep(2)
        os._exit(0)
    threading.Thread(target=espera, daemon=True).start()


def registro(nombre):
    """Sin consola, lo que cada pieza cuenta queda en un archivo."""
    ruta = en_datos("registros", nombre + ".log")
    os.makedirs(os.path.dirname(ruta), exist_ok=True)
    try:
        if os.path.getsize(ruta) > 1_000_000:
            os.replace(ruta, ruta + ".old")
    except OSError:
        pass
    sys.stdout = sys.stderr = open(ruta, "a", encoding="utf-8", errors="replace", buffering=1)
    print(time.strftime("--- %Y-%m-%d %H:%M:%S"), nombre, VERSION)


def pieza(que, args):
    cuida_padre()
    registro(que)
    sys.argv = [que, *args]
    if que == "lector":
        import lector as m
        m.APPDIR, m.LOG = DATOS, os.devnull  # ya queda en registros
    elif que == "overlay":
        import overlay as m
        m.APPDIR, m.CFG, m.WEB = DATOS, en_datos("overlay.json"), os.path.join(RES, "web")
    elif que == "entrenar":
        import entrenar as m
    else:
        import habilidades as m
    try:
        m.main()
    except Exception:
        import traceback
        traceback.print_exc()
        sys.exit(1)


PIEZAS = ("lector", "overlay", "entrenar", "habilidades")
EN_JUEGO = (*G.DRAFTING, G.LIVE, "DOTA_GAMERULES_STATE_PRE_GAME", "DOTA_GAMERULES_STATE_WAIT_FOR_PLAYERS_TO_LOAD",
            "DOTA_GAMERULES_STATE_TEAM_SHOWCASE", "DOTA_GAMERULES_STATE_WAIT_FOR_MAP_TO_LOAD")


def en_partida():
    s = G.snapshot(time.time())
    return bool(s["connected"] and s.get("game_state") in EN_JUEGO)


def edad(ruta):
    try:
        return time.time() - os.path.getmtime(ruta)
    except OSError:
        return float("inf")


class App:
    def __init__(self, cfg):
        self.cfg, self.fin = cfg, threading.Event()
        self.vista, self.cerrada = time.time(), 0.0  # última señal de la página, y cuándo avisó que se cerraba
        self.ventana = None
        self.hijos, self.tarea, self.caidas = {}, None, {}
        self.celular, self.celular_visto, self.espejo = None, 0.0, None  # servidor para el celular, su última señal y el draft de la ventana

    # -- ver en el celular --
    def enciende_celular(self):
        if self.celular:
            return
        if not self.cfg["clave_celular"]:
            self.cfg.pon(clave_celular=secrets.token_urlsafe(18))
        self.celular_visto = 0.0
        self.celular = Servidor(("0.0.0.0", PUERTO + 1), ManejadorCelular)
        threading.Thread(target=self.celular.serve_forever, daemon=True).start()

    def apaga_celular(self):
        s, self.celular = self.celular, None
        if s:
            s.shutdown()
            s.server_close()

    def estado_celular(self):
        on = bool(self.celular)
        l = direcciones() if on else []
        for d in l:
            d["url"] = f"http://{d['ip']}:{PUERTO + 1}/"
            d["qr"] = qr(d["url"] + "?k=" + self.cfg["clave_celular"])
        return {"on": on, "direcciones": l, "visto": round(time.time() - self.celular_visto) if self.celular_visto else None, "windows": WIN}

    def accion_celular(self, d):
        if d.get("firewall") is True:
            if not WIN or not permiso_firewall():
                return 400, {"error": "Windows no dio el permiso."}
        elif d.get("clave") is True:  # los celulares que ya habían entrado dejan de poder
            self.cfg.pon(clave_celular=secrets.token_urlsafe(18))
            self.celular_visto = 0.0
        elif type(d.get("on")) is bool:
            try:
                self.enciende_celular() if d["on"] else self.apaga_celular()
            except OSError:
                return 500, {"error": f"Otro programa está usando el puerto {PUERTO + 1}. Reinicia el PC y prueba otra vez."}
            self.cfg.pon(celular=d["on"])
        else:
            return 400, {"error": "celular"}
        return 200, self.estado_celular()

    # -- lector y overlay --
    def piezas_vivas(self):
        out = {"lector": os.environ.get("XDG_SESSION_TYPE") != "wayland" or WIN, "overlay": WIN}
        return [k for k, v in out.items() if v]

    def revisa_piezas(self):
        for k in self.piezas_vivas():
            p = self.hijos.get(k)
            if p and p.poll() is None:
                continue
            ya = time.time()
            if p is None or ya - self.caidas.get(k, 0) > 30:  # si se cae, se vuelve a abrir sin insistir demasiado
                self.caidas[k] = ya
                self.hijos[k] = lanza(k, "--server", URL, *(("--token", self.cfg["token"]) if k == "lector" else
                                                            ("--opacidad", str(self.cfg["opacidad"] / 100))))

    def vivas(self):
        """Qué piezas siguen corriendo de verdad; la que se cayó sale en falso hasta que se vuelve a abrir."""
        return {k: self.hijos[k].poll() is None for k in self.piezas_vivas() if k in self.hijos}

    def reabre(self, k, antes=None):
        """Cierra la pieza, hace lo que haga falta mientras no está y la abre otra vez ya."""
        p = self.hijos.pop(k, None)
        if p and p.poll() is None:
            p.terminate()
            p.wait(10)
        if antes:
            antes()
        self.revisa_piezas()

    # -- entrenamiento --
    def toca(self):
        """Qué tarea de datos falta: el modelo de tu rango y, después, el orden de habilidades."""
        if self.cfg["cuenta"] is None:
            return None
        hace = lambda k: time.time() - self.cfg["intento"].get(k, 0)
        otra = self.cfg["modelo_de"] != self.cfg["cuenta"]
        if (otra or edad(en_datos("model.json")) > DIA) and hace("entrenar") > 3600:
            return "entrenar"
        if os.path.exists(en_datos("partidas.db")) and edad(en_datos("habilidades.json")) > DIA and hace("habilidades") > 3600:
            return "habilidades"
        return None

    def revisa_tareas(self):
        if self.tarea:
            k, p, cuenta = self.tarea
            if p.poll() is None:
                if en_partida() or (k == "entrenar" and cuenta != self.cfg["cuenta"]):
                    p.terminate()  # lo descargado queda guardado: después sigue donde iba
                    p.wait(10)
                    self.tarea = None
                    self.cfg.pon(intento={**self.cfg["intento"], k: 0})
                return
            self.tarea = None
            if p.returncode == 0 and k == "entrenar":
                self.cfg.pon(modelo_de=cuenta)
        k = None if en_partida() else self.toca()
        if not k:
            return
        self.cfg.pon(intento={**self.cfg["intento"], k: time.time()})
        cuenta = self.cfg["cuenta"]
        # Más despacio que en el servidor: el cupo de OpenDota (60 por minuto) se comparte con la página
        if k == "entrenar":
            a = ["--account", cuenta, "--db", en_datos("partidas.db"), "--out", en_datos("model.json"), "--delay", "1.6"]
        else:
            a = ["--partidas", en_datos("partidas.db"), "--db", en_datos("habilidades.db"), "--out", en_datos("habilidades.json"),
                 "--new", "400", "--delay", "2"]
        self.tarea = (k, lanza(k, *a, lento=True), cuenta)

    # -- lo que ve la página --
    def estado(self):
        cs = carpetas_steam()
        dota = carpeta_dota(cs)
        m = en_datos("model.json")
        return {"version": VERSION, "cuenta": self.cfg["cuenta"], "guia": self.cfg["guia"], "cuentas": cuentas_steam(cs),
                "dota": dota, "cfg": bool(dota) and cfg_al_dia(dota, self.cfg["token"]),
                "opcion": opcion_lanzamiento(cs, self.cfg["cuenta"]), "partida": en_partida(),
                "modelo": int(os.path.getmtime(m)) if os.path.exists(m) else None, "tarea": self.tarea[0] if self.tarea else None,
                "lector": "lector" in self.piezas_vivas(), "overlay": "overlay" in self.piezas_vivas(), "vivas": self.vivas(), "datos": DATOS,
                "celular": bool(self.celular)}

    def accion(self, que, d):
        if que == "celular":
            return self.accion_celular(d)
        if que == "espejo":
            self.espejo = d
            return 200, {}
        if que == "cuenta":
            v = "" if d.get("id") == "" else id_cuenta(d.get("id"))
            if v is None:
                return 400, {"error": "Ese ID no parece de Dota. Es un número de hasta 10 cifras."}
            if v != self.cfg["cuenta"]:
                self.cfg.pon(cuenta=v, intento={**self.cfg["intento"], "entrenar": 0})
        elif que == "abrir":
            if d.get("pieza") not in self.piezas_vivas():
                return 400, {"error": "pieza"}
            self.reabre(d["pieza"])
        elif que == "overlay":
            o = 85 if d.get("restaurar") is True else d.get("opacidad")
            if type(o) is not int or not 30 <= o <= 100:
                return 400, {"error": "opacidad"}
            self.cfg.pon(opacidad=o)

            def olvida():  # sitio, tamaño y panel de compras vuelven a los de fábrica
                try:
                    os.remove(en_datos("overlay.json"))
                except OSError:
                    pass
            if "overlay" in self.piezas_vivas():
                self.reabre("overlay", olvida if d.get("restaurar") is True else None)
        elif que == "guia":
            self.cfg.pon(guia=d.get("ver") is True)
        elif que == "dota":
            dota = carpeta_dota(carpetas_steam())
            if not dota:
                return 404, {"error": "No encontré Dota 2 en este PC."}
            try:
                conecta_dota(dota, self.cfg["token"])
            except OSError as e:
                return 500, {"error": f"No pude escribir en la carpeta de Dota: {e.strerror}."}
        else:
            return 404, {"error": "ruta"}
        return 200, self.estado()

    # -- vida del programa --
    def ciclo(self):
        """Termina al cerrar la ventana. Una recarga también avisa que se cierra, pero vuelve a dar señal enseguida."""
        callada, antes = 0, None  # se cuentan vueltas y no horas: así suspender el PC no lo cierra
        while not self.fin.wait(2):
            try:
                self.revisa_piezas()
                self.revisa_tareas()
            except Exception as e:
                print("Algo falló y lo reintento:", repr(e))
            ya = time.time()
            callada, antes = callada + 1 if self.vista == antes else 0, self.vista
            murio = self.ventana is not None and self.ventana.poll() is not None and callada > 8  # se cayó sin avisar
            if (self.cerrada > self.vista and ya - self.cerrada > 6) or murio or callada > 900:
                break
        self.termina()

    def termina(self):
        for p in [*self.hijos.values(), *([self.tarea[1]] if self.tarea else [])]:
            if p.poll() is None:
                p.terminate()


# --- Servidor local ---
TIPOS = {".html": "text/html; charset=utf-8", ".json": "application/json", ".js": "text/javascript; charset=utf-8", ".cfg": "application/octet-stream",
         ".css": "text/css; charset=utf-8", ".webp": "image/webp", ".png": "image/png"}
# Lo único que se sirve de web/ además de la página: nada de rutas con puntos ni carpetas de más
SITIO = re.compile(r"/(estilo\.css|js/[a-z]+\.js|assets/draftor/(heroes|avatars|covers|escenas)/\d{1,4}\.webp)")


def retratos():
    """Qué héroes tienen retrato propio completo y qué escenas hay. Vacío si este paquete no los trae."""
    d = os.path.join(RES, "web", "assets", "draftor")

    def ids(c):
        try:
            return {int(f[:-5]) for f in os.listdir(os.path.join(d, c)) if re.fullmatch(r"\d+\.webp", f)}
        except OSError:
            return set()
    return sorted(ids("heroes") & ids("avatars") & ids("covers")), sorted(ids("escenas"))


def ejemplo_overlay(opacidad):
    """Los renglones que dibujaría el overlay ahora mismo o, si no hay partida, su ejemplo. Los arma el mismo código."""
    import overlay as O
    s = G.snapshot(time.time())
    filas = O.lineas(s) or O.lineas({"prueba": 9})
    return {"filas": filas, "opacidad": opacidad}


class Manejador(G.Handler):
    app = None

    def de_casa(self):
        """Solo esta página: ni otros equipos ni otras webs abiertas en el navegador."""
        casa = {f"127.0.0.1:{PUERTO}", f"localhost:{PUERTO}"}
        o = self.headers.get("Origin")
        return self.headers.get("Host") in casa and (not o or o in {"http://" + c for c in casa})

    def archivo(self, cuerpo, ext):
        self.send_response(200)
        self.send_header("Content-Type", TIPOS[ext])
        self.send_header("Cache-Control", f"max-age={DIA}" if ext == ".webp" else "no-cache")
        self.send_header("X-Frame-Options", "DENY")
        self.send_header("Content-Length", str(len(cuerpo)))
        self.end_headers()
        self.wfile.write(cuerpo)

    def pagina(self, guion):
        """La misma página para todos; lo propio de la ventana o del celular va en su guion."""
        with open(os.path.join(RES, "web", "index.html"), encoding="utf-8") as f:
            h = f.read().replace("<head>", f'<head>\n<meta name="google" content="notranslate">\n<script src="app/{guion}"></script>', 1)
        return self.archivo(h.encode(), ".html")

    def guion(self, nombre):
        with open(os.path.join(RES, "web", nombre), encoding="utf-8") as f:
            js = f.read()
        r, e = retratos()
        return self.archivo(f"window.CUENTA={json.dumps(self.app.cfg['cuenta'])};window.RETRATOS={json.dumps(r)};window.ESCENAS_ID={json.dumps(e)};\n{js}".encode(), ".js")

    def do_GET(self):
        if not self.de_casa():
            return self.reply(403, {"error": "origen"})
        ruta, a = self.path.split("?")[0], self.app
        if ruta.startswith("/gsi"):
            if "Mozilla" in (self.headers.get("User-Agent") or ""):
                a.vista = time.time()
            return super().do_GET()
        if ruta == "/app/estado":
            a.vista = time.time()
            e = a.estado()
            if "?" not in self.path:
                e["modelo"] = -1  # una ventana de la 1.6.0 o anterior que quedó abierta al actualizar: con esto se recarga sola
            return self.reply(200, e)
        if ruta in ("/", "/index.html"):
            a.vista = time.time()
            return self.pagina("escritorio.js")
        if ruta == "/app/escritorio.js":
            return self.guion("escritorio.js")
        if ruta == "/app/celular":
            return self.reply(200, a.estado_celular())
        if ruta == "/app/overlay":
            return self.reply(200, ejemplo_overlay(a.cfg["opacidad"]))
        if ruta == "/" + CFG_DOTA:
            return self.archivo(texto_cfg(a.cfg["token"]).encode(), ".cfg")
        return self.comun(ruta)

    def comun(self, ruta):
        """Lo que se sirve igual a la ventana y al celular."""
        if SITIO.fullmatch(ruta):
            try:
                with open(os.path.join(RES, "web", *ruta[1:].split("/")), "rb") as f:
                    return self.archivo(f.read(), os.path.splitext(ruta)[1])
            except OSError:
                return self.reply(404, {"error": "ruta"})
        if ruta == "/config.json":
            return self.reply(200, {"account": self.app.cfg["cuenta"] or ""})
        sitio = {"/model.json": DATOS, "/habilidades.json": DATOS, "/amenazas.json": os.path.join(RES, "web"),
                 "/posiciones.json": os.path.join(RES, "web")}.get(ruta)
        try:
            with open(os.path.join(sitio, ruta[1:]), "rb") as f:
                return self.archivo(f.read(), ".json")
        except (OSError, TypeError):
            return self.reply(404, {"error": "ruta"})

    def do_POST(self):
        if not self.de_casa():
            return self.reply(403, {"error": "origen"})
        if not self.path.startswith("/app/"):
            return super().do_POST()
        if self.path == "/app/cierra":
            self.app.cerrada = time.time()
            return self.reply(200, {})
        try:
            n = int(self.headers.get("Content-Length") or 0)
            d = json.loads(self.rfile.read(n)) if 0 < n < 10_000 else None
        except ValueError:
            d = None
        if not isinstance(d, dict) or "application/json" not in (self.headers.get("Content-Type") or ""):
            return self.reply(400, {"error": "json"})
        self.reply(*self.app.accion(self.path[5:], d))


class ManejadorCelular(Manejador):
    """Lo que ve el celular: leer y nada más, con la clave del código QR. Ni el archivo de Dota, ni Ajustes, ni cerrar el programa."""

    def pasa(self):
        """La clave llega en el enlace del QR la primera vez y después en una cookie."""
        clave = self.app.cfg["clave_celular"]
        igual = lambda v: bool(clave) and hmac.compare_digest(v.encode(), clave.encode())
        ruta, _, q = self.path.partition("?")
        if ruta == "/" and q.startswith("k=") and igual(q[2:]):
            return "entra"
        return any(igual(c.strip()[8:]) for c in (self.headers.get("Cookie") or "").split(";") if c.strip().startswith("draftor="))

    def do_GET(self):
        if not de_la_red(self.client_address[0]):
            return self.reply(403, {"error": "red"})
        p, ruta, a = self.pasa(), self.path.split("?")[0], self.app
        if p == "entra":  # la clave pasa a la cookie y desaparece de la dirección
            self.send_response(303)
            self.send_header("Location", "/")
            self.send_header("Set-Cookie", f"draftor={a.cfg['clave_celular']}; Path=/; Max-Age={DIA * 365}; HttpOnly; SameSite=Lax")
            self.send_header("Cache-Control", "no-store")
            self.send_header("Content-Length", "0")
            return self.end_headers()
        if not p:
            if ruta not in ("/", "/index.html"):
                return self.reply(403, {"error": "clave"})
            return self.aviso("Escanea el código otra vez", "En tu PC, abre Draftor y pulsa «Ver en el celular».")
        a.celular_visto = time.time()
        if ruta in ("/", "/index.html"):
            return self.pagina("celular.js")
        if ruta == "/app/celular.js":
            return self.guion("celular.js")
        if ruta == "/gsi/state":
            return self.reply(200, {**G.snapshot(time.time()), "espejo": a.espejo, "version": VERSION, "cuenta": a.cfg["cuenta"]})
        if ruta == "/gsi/history":
            return self.reply(200, G.DB.list() if G.DB else [])
        return self.comun(ruta)

    def aviso(self, titulo, texto):
        b = (f'<!DOCTYPE html><html lang="es"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>Draftor</title>'
             f'<body style="margin:0;min-height:90vh;display:grid;place-content:center;text-align:center;padding:24px;background:#0A0D13;color:#F5F6FA;'
             f'font:17px/1.5 system-ui"><h1 style="font-size:24px;margin:0 0 8px">{html.escape(titulo)}</h1><p style="margin:0;color:#9CAABC">{html.escape(texto)}</p>').encode()
        self.send_response(403)
        self.send_header("Content-Type", TIPOS[".html"])
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_POST(self):
        self.reply(403, {"error": "solo para mirar"})


class Servidor(G.ThreadingHTTPServer):
    allow_reuse_address = not WIN  # en Windows dejaría abrir dos veces el mismo puerto
    daemon_threads = True


# --- Ventana ---
def navegador():
    """Edge o Chrome, que saben abrir una página como ventana propia. None si no hay."""
    if WIN:
        bases = [os.environ.get(k) for k in ("ProgramFiles(x86)", "ProgramFiles", "LOCALAPPDATA")]
        rutas = [os.path.join(b, p) for p in (r"Microsoft\Edge\Application\msedge.exe", r"Google\Chrome\Application\chrome.exe",
                                              r"BraveSoftware\Brave-Browser\Application\brave.exe") for b in bases if b]
        return next((r for r in rutas if os.path.isfile(r)), None)
    return next(filter(None, map(shutil.which, ("google-chrome", "google-chrome-stable", "chromium",
                                                "chromium-browser", "brave-browser", "microsoft-edge"))), None)


def medida():
    """La ventana, centrada y sin pasarse de la pantalla: en un portátil pequeño 1440x900 no cabe."""
    w, h = 1440, 900
    if not WIN:
        return [f"--window-size={w},{h}"]
    import ctypes
    from ctypes import wintypes
    r = wintypes.RECT()
    if not ctypes.windll.user32.SystemParametersInfoW(0x30, 0, ctypes.byref(r), 0):  # el área libre, sin la barra de tareas
        return [f"--window-size={w},{h}"]
    W, H = r.right - r.left, r.bottom - r.top
    w, h = min(w, W), min(h, H)
    return [f"--window-size={w},{h}", f"--window-position={r.left + (W - w) // 2},{r.top + (H - h) // 2}"]


# El color de fondo de la aplicación (#0A0D13) como lo guarda el navegador: un entero ARGB con signo
TEMA = {"browser": {"theme": {"color_scheme": 2, "color_scheme2": 2, "user_color": -16118509, "user_color2": -16118509, "color_variant2": 1}},
        "extensions": {"theme": {"system_theme": 0}}}


def pinta_barra(carpeta):
    """La barra de título, del color de la aplicación. Se anota en las preferencias de la ventana, sin tocar las demás."""
    f = os.path.join(carpeta, "Default", "Preferences")
    try:
        d = {}
        if os.path.exists(f):
            with open(f, encoding="utf-8") as a:
                d = json.load(a)

        def junta(x, y):
            for k, v in y.items():
                if isinstance(v, dict):
                    if not isinstance(x.get(k), dict):
                        x[k] = {}
                    junta(x[k], v)
                else:
                    x[k] = v
        antes = json.dumps(d)
        junta(d, TEMA)
        if json.dumps(d) != antes:
            os.makedirs(os.path.dirname(f), exist_ok=True)
            with open(f + ".nuevo", "w", encoding="utf-8") as a:
                json.dump(d, a, ensure_ascii=False)
            os.replace(f + ".nuevo", f)
    except (OSError, ValueError, AttributeError) as e:
        print("barra de título:", e)  # es solo el color: la ventana abre igual


def abre_ventana(url=URL):
    """Devuelve el proceso de la ventana, o None si la muestra un navegador que ya estaba abierto."""
    n = navegador()
    if n:
        pinta_barra(en_datos("ventana"))
        # Sin frenar la página cuando Dota la tapa, y con la voz permitida desde el comienzo
        p = subprocess.Popen([n, f"--app={url}", f"--user-data-dir={en_datos('ventana')}", *medida(), "--force-dark-mode", "--no-first-run",
                              "--no-default-browser-check", "--autoplay-policy=no-user-gesture-required",
                              "--disable-background-timer-throttling", "--disable-renderer-backgrounding",
                              "--disable-backgrounding-occluded-windows", "--disable-features=Translate"],
                             stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        try:
            if p.wait(3) == 0:
                return None  # se la pasó a una ventana que ya estaba abierta
        except subprocess.TimeoutExpired:
            return p
    webbrowser.open(url)
    return None


def avisa(texto):
    print(texto)
    if WIN:
        import ctypes
        ctypes.windll.user32.MessageBoxW(None, texto, "Draftor", 0x10)
    elif shutil.which("notify-send"):
        subprocess.run(["notify-send", "Draftor", texto], check=False)


def ya_abierta():
    import urllib.request
    try:
        op = urllib.request.build_opener(urllib.request.ProxyHandler({}))
        with op.open(URL + "/app/estado", timeout=4) as r:
            return "version" in json.load(r)
    except (OSError, ValueError):
        return False


def prepara():
    """Lo que cambia por venir empaquetado."""
    os.makedirs(DATOS, exist_ok=True)
    if getattr(sys, "frozen", False) and not WIN:
        # El navegador debe usar las bibliotecas del sistema, no las que trae el paquete
        viejo = os.environ.pop("LD_LIBRARY_PATH_ORIG", None)
        os.environ.pop("LD_LIBRARY_PATH", None)
        if viejo:
            os.environ["LD_LIBRARY_PATH"] = viejo
        import certifi
        os.environ.setdefault("SSL_CERT_FILE", certifi.where())


def main():
    prepara()
    if sys.argv[1:2] and sys.argv[1] in PIEZAS:
        return pieza(sys.argv[1], sys.argv[2:])
    sin_ventana = "--sin-ventana" in sys.argv
    if ya_abierta():
        if not sin_ventana:
            abre_ventana()
        return
    registro("app")
    cfg = Config(en_datos("config.json"))
    if cfg["cuenta"] is None:
        c = cuentas_steam(carpetas_steam())
        if len(c) == 1:  # con varias cuentas en el PC, elige la persona
            cfg.pon(cuenta=c[0]["id"])
    try:
        srv = Servidor(("127.0.0.1", PUERTO), Manejador)
    except OSError:
        return avisa(f"Otro programa está usando el puerto {PUERTO}. Reinicia el PC y vuelve a abrir Draftor.")
    db = en_datos("historial.db")
    G.backup(db, en_datos("copias"))
    G.DB, G.TOKEN, Manejador.app = G.History(db), cfg["token"], App(cfg)
    if cfg["celular"]:
        try:
            Manejador.app.enciende_celular()
        except OSError as e:
            print("No pude abrir la vista del celular:", e)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    if not sin_ventana:
        Manejador.app.ventana = abre_ventana()
    try:
        Manejador.app.ciclo()
    except KeyboardInterrupt:
        Manejador.app.termina()


if __name__ == "__main__":
    main()
