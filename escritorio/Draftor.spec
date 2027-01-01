# Empaqueta el programa de escritorio:  pyinstaller escritorio/Draftor.spec
import os, sys
raiz = os.path.dirname(SPECPATH)
web = [(os.path.join(raiz, "web", f), "web") for f in ("index.html", "estilo.css", "escritorio.js", "celular.js", "amenazas.json", "posiciones.json", "heroes-id.json")]
web.append((os.path.join(raiz, "web", "js", "*.js"), "web/js"))
# Los retratos propios no están en el repositorio (ver docs/draftor-2.md). Sin ellos la aplicación usa los de Dota
web += [(os.path.join(raiz, "web", "assets", "draftor", c), f"web/assets/draftor/{c}") for c in ("heroes", "avatars", "covers", "overlay", "escenas")
        if os.path.isdir(os.path.join(raiz, "web", "assets", "draftor", c))]
a = Analysis([os.path.join(raiz, "escritorio.py")], pathex=[raiz], datas=web,
             hiddenimports=["lector", "overlay", "entrenar", "habilidades"], excludes=["matplotlib", "pytest", "PIL", "IPython"])
exe = EXE(PYZ(a.pure), a.scripts, exclude_binaries=True, name="Draftor", console=False, upx=False,
          icon=os.path.join(SPECPATH, "icono.ico") if sys.platform == "win32" else None)
COLLECT(exe, a.binaries, a.datas, name="Draftor", upx=False)
