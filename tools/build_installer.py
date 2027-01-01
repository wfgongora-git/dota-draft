#!/usr/bin/env python3
"""Genera instalar-completo.sh: un solo archivo que lleva adentro todo lo que instalar.sh necesita."""
import glob, os
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
FILES = ["web/index.html", "web/estilo.css", *sorted(glob.glob("web/js/*.js")), "web/amenazas.json", "web/posiciones.json", "entrenar.py", "habilidades.py", "gsi_server.py", "lector.py", "overlay.py", "iniciar-lector.bat", "requirements.txt", "actualizar.sh", "instalar.sh"]
out = ["""#!/usr/bin/env bash
# Asistente de draft Dota 2 - instalador completo, todo en un archivo.
# Uso, dentro del LXC como root:   bash instalar-completo.sh
# Generado por tools/build_installer.py: no lo edites a mano.
set -euo pipefail
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/web/js"
"""]
for i, f in enumerate(FILES):
    with open(f, encoding="utf-8") as fh:
        body = fh.read().rstrip("\n") + "\n"
    end = f"__DOTA_ARCHIVO_{i}__"
    assert end not in body
    out.append(f"cat > \"$TMP/{f}\" <<'{end}'\n{body}{end}\n")
out.append('bash "$TMP/instalar.sh"\n')
with open("instalar-completo.sh", "w", encoding="utf-8") as fh:
    fh.write("".join(out))
os.chmod("instalar-completo.sh", 0o755)
