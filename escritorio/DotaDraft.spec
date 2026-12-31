# Empaqueta el programa de escritorio:  pyinstaller escritorio/DotaDraft.spec
import os, sys
raiz = os.path.dirname(SPECPATH)
web = [(os.path.join(raiz, "web", f), "web") for f in ("index.html", "escritorio.js", "amenazas.json", "posiciones.json")] + [(os.path.join(SPECPATH, "Saira-OFL.txt"), "web")]
a = Analysis([os.path.join(raiz, "escritorio.py")], pathex=[raiz], datas=web,
             hiddenimports=["lector", "overlay", "entrenar", "habilidades"], excludes=["matplotlib", "pytest", "PIL", "IPython"])
exe = EXE(PYZ(a.pure), a.scripts, exclude_binaries=True, name="DotaDraft", console=False, upx=False,
          icon=os.path.join(SPECPATH, "icono.ico") if sys.platform == "win32" else None)
COLLECT(exe, a.binaries, a.datas, name="DotaDraft", upx=False)
