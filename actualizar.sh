#!/usr/bin/env bash
# Mantiene este servidor al día con el repositorio. Si es público entra directo; si es privado, con una llave.
# El instalador lo deja como el comando:  dota-draft-actualizar
#   dota-draft-actualizar             descarga la última versión y la instala
#   dota-draft-actualizar --forzar    reinstala aunque no haya cambios
#   dota-draft-actualizar --conectar  solo conecta con GitHub (lo usa el instalador)
set -euo pipefail
APP="${APP:-/opt/dota-draft}"
SLUG=wfgongora-git/dota-draft
PUBLIC="${PUBLIC_URL:-https://github.com/$SLUG.git}"
URL="${REPO_URL:-git@github.com:$SLUG.git}"
REPO="$APP/repo"
KEY="$APP/github_key"
HOSTS="$APP/github_hosts"

[ "$(id -u)" -eq 0 ] || { echo "Corre esto como root."; exit 1; }
if ! command -v git >/dev/null || ! command -v ssh-keygen >/dev/null; then
  apt-get update -qq
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq git openssh-client >/dev/null
fi
mkdir -p "$APP"
# Llave propia de este LXC. Solo sirve para leer este repositorio.
[ -s "$KEY" ] || ssh-keygen -q -t ed25519 -N "" -C "lxc-dota-draft" -f "$KEY"
# Identidad pública de GitHub: evita conectarse a un impostor
echo "github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl" > "$HOSTS"
export GIT_SSH_COMMAND="ssh -i $KEY -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=15 -o UserKnownHostsFile=$HOSTS -o StrictHostKeyChecking=yes"

can_read() { ERR="$(git ls-remote "$URL" refs/heads/master 2>&1 >/dev/null)"; }

connect() {
  if GIT_TERMINAL_PROMPT=0 git -c credential.helper= ls-remote "$PUBLIC" refs/heads/master >/dev/null 2>&1; then URL="$PUBLIC"; return 0; fi
  can_read && return 0
  if [ ! -t 0 ]; then
    echo "Falta conectar con GitHub. Corre a mano: dota-draft-actualizar"
    return 1
  fi
  cat <<TXT

--- Conectar con GitHub (una sola vez) ---
1. Abre  https://github.com/$SLUG/settings/keys/new
2. En "Title" escribe:  LXC Dota
3. En "Key" pega esta línea completa:

$(cat "$KEY.pub")

4. NO marques "Allow write access" y toca "Add key".

TXT
  while true; do
    read -r -p "Cuando esté lista presiona Enter (o escribe s para saltar): " ans || return 1
    [ "$ans" = "s" ] && return 1
    can_read && { echo "Conectado con GitHub."; return 0; }
    echo "Todavía no hay acceso. GitHub respondió: $(echo "$ERR" | head -n 1)"
  done
}

connect || { echo "Sin conexión con GitHub: la página sigue funcionando igual. Puedes hacerlo después con: dota-draft-actualizar"; exit 2; }

old=""
if [ -d "$REPO/.git" ]; then
  old="$(git -C "$REPO" rev-parse HEAD)"
  git -C "$REPO" remote set-url origin "$URL"
  git -C "$REPO" fetch -q origin master
  git -C "$REPO" reset -q --hard origin/master   # copia de solo lectura: siempre igual a GitHub
else
  rm -rf "$REPO"
  git clone -q --branch master "$URL" "$REPO"
fi
[ "${1:-}" = "--conectar" ] && exit 0

new="$(git -C "$REPO" rev-parse HEAD)"
installed="$(cat "$APP/version" 2>/dev/null || true)"
if [ "$new" = "$installed" ] && [ "${1:-}" != "--forzar" ]; then
  echo "Ya tienes la última versión ($(git -C "$REPO" log -1 --format='%h, %cs'))."
  exit 0
fi
if [ -n "$installed" ] && git -C "$REPO" cat-file -e "$installed" 2>/dev/null; then
  echo "Novedades:"
  git -C "$REPO" log --no-merges --format='  - %s' "$installed..$new"
  # Reentrenar tarda: solo si cambió el entrenamiento o todavía no hay modelo
  if [ -s "${WEB:-/var/www/dota-draft}/model.json" ] && git -C "$REPO" diff --quiet "$installed" "$new" -- entrenar.py requirements.txt; then
    export SKIP_TRAIN=1
  fi
fi
exec bash "$REPO/instalar.sh"
