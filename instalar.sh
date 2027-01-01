#!/usr/bin/env bash
# Instala o actualiza el asistente de draft en un LXC Debian/Ubuntu (como root):
#   bash instalar.sh
# Después, para actualizar desde GitHub:   dota-draft-actualizar
# Opcional:  PORT=8090 ACCOUNT=tu_id TRAIN_TZ=America/Lima SKIP_TRAIN=1 bash instalar.sh
set -euo pipefail
CONF=/opt/dota-draft/config
saved() { sed -n "s/^$1=//p" "$CONF" 2>/dev/null || true; }   # lo que elegiste la vez anterior
PORT="${PORT:-$(saved PORT)}"; PORT="${PORT:-8080}"
ACCOUNT="${ACCOUNT:-$(saved ACCOUNT)}"
TRAIN_TZ="${TRAIN_TZ:-$(saved TRAIN_TZ)}"; TRAIN_TZ="${TRAIN_TZ:-$(readlink -f /etc/localtime | sed -n "s#.*/zoneinfo/##p")}"; TRAIN_TZ="${TRAIN_TZ:-UTC}"   # la del servidor
GSI_HOST="${GSI_HOST:-$(saved GSI_HOST)}"
SRC="$(cd "$(dirname "$0")" && pwd)"
WEB=/var/www/dota-draft
APP=/opt/dota-draft
LOG=/var/log/dota-draft.log
IP="${GSI_HOST:-$(hostname -I | awk '{print $1}')}"

[ "$(id -u)" -eq 0 ] || { echo "Corre este script como root."; exit 1; }

if [ -z "$ACCOUNT" ] && [ ! -f "$CONF" ] && [ -t 0 ]; then
  echo "Tu ID de cuenta de Dota (el número de tu perfil en el juego, o el de tu página en opendota.com/players/...)."
  echo "Sirve para usar partidas de tu rango y tu historial. Presiona Enter si prefieres ponerlo después."
  read -r -p "ID: " ACCOUNT || true
fi
ACCOUNT="$(printf %s "$ACCOUNT" | tr -cd 0-9)"
# Si pegaron el SteamID64, se convierte al ID de Dota
if [ "${#ACCOUNT}" -eq 17 ]; then ACCOUNT=$((ACCOUNT - 76561197960265728)); fi

echo "==> Paquetes"
apt-get update -qq
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq nginx python3 python3-venv ca-certificates curl tzdata cron >/dev/null

echo "==> Archivos"
mkdir -p "$WEB/js" "$APP"
install -m 644 "$SRC"/web/js/*.js "$WEB/js/"
install -m 644 "$SRC/web/index.html" "$SRC/web/estilo.css" "$SRC/web/amenazas.json" "$SRC/web/posiciones.json" "$WEB/"
install -m 644 "$SRC/lector.py" "$SRC/overlay.py" "$WEB/"
install -m 755 "$SRC/entrenar.py" "$SRC/habilidades.py" "$SRC/gsi_server.py" "$APP/"
install -m 755 "$SRC/actualizar.sh" /usr/local/bin/dota-draft-actualizar
printf 'PORT=%s\nACCOUNT=%s\nTRAIN_TZ=%s\nGSI_HOST=%s\n' "$PORT" "$ACCOUNT" "$TRAIN_TZ" "$GSI_HOST" > "$CONF"
rm -f "$WEB/instalar-lector.ps1" "$APP/instalar-lector.ps1" "$APP/lector.py" "$APP/iniciar-lector.bat"

printf '{"account":"%s"}\n' "$ACCOUNT" > "$WEB/config.json"

# Clave para que el receptor solo acepte datos de tu Dota. Se conserva al actualizar.
[ -s "$APP/gsi_token" ] || od -An -N18 -tx1 /dev/urandom | tr -d ' \n' > "$APP/gsi_token"
chown root:www-data "$APP/gsi_token"; chmod 640 "$APP/gsi_token"
TOKEN="$(cat "$APP/gsi_token")"

cat > "$WEB/gamestate_integration_draft.cfg" <<CFG
"dota-draft"
{
    "uri"           "http://${IP}:${PORT}/gsi"
    "timeout"       "5.0"
    "buffer"        "0.1"
    "throttle"      "0.5"
    "heartbeat"     "10.0"
    "data"
    {
        "provider"  "1"
        "map"       "1"
        "player"    "1"
        "hero"      "1"
        "items"     "1"
        "abilities" "1"
        "events"    "1"
    }
    "auth"
    {
        "token"     "${TOKEN}"
    }
}
CFG
sed -e "s#__SERVER__#http://${IP}:${PORT}#" -e "s#__TOKEN__#${TOKEN}#" -e 's/$/\r/' "$SRC/iniciar-lector.bat" > "$WEB/iniciar-lector.bat"
chmod 644 "$WEB"/*

echo "==> Receptor de Dota"
cat > /etc/systemd/system/dota-draft-gsi.service <<UNIT
[Unit]
Description=Receptor de Dota 2 para el asistente de draft
After=network.target

[Service]
User=www-data
ExecStart=/usr/bin/python3 $APP/gsi_server.py --port 3001 --token-file $APP/gsi_token --db /var/lib/dota-draft/historial.db
StateDirectory=dota-draft
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable -q dota-draft-gsi
systemctl restart dota-draft-gsi

echo "==> nginx en el puerto $PORT"
cat > /etc/nginx/sites-available/dota-draft <<NGINX
server {
    listen ${PORT};
    root ${WEB};
    index index.html;
    access_log off;
    gzip on;
    gzip_types application/json application/javascript text/css;
    add_header Cache-Control "no-cache";
    location /gsi {
        proxy_pass http://127.0.0.1:3001;
        client_max_body_size 2m;
    }
    location ~ \.(cfg|bat|py)\$ {
        default_type application/octet-stream;
        types { }
        add_header Cache-Control "no-cache";
        add_header Content-Disposition "attachment";
    }
}
NGINX
ln -sf /etc/nginx/sites-available/dota-draft /etc/nginx/sites-enabled/dota-draft
nginx -t -q
systemctl enable -q nginx
systemctl restart nginx

echo "==> Entorno de Python"
[ -x "$APP/venv/bin/python" ] || python3 -m venv "$APP/venv"
"$APP/venv/bin/pip" install --quiet --disable-pip-version-check --upgrade -r "$SRC/requirements.txt"

cat > "$APP/reentrenar.sh" <<RETRAIN
#!/usr/bin/env bash
# flock evita que dos entrenamientos corran a la vez
cd $APP && exec flock -n $APP/.lock $APP/venv/bin/python -u entrenar.py --account "$ACCOUNT" --db $APP/partidas.db --out $WEB/model.json "\$@"
RETRAIN
chmod +x "$APP/reentrenar.sh"
cat > "$APP/habilidades.sh" <<HAB
#!/usr/bin/env bash
# Orden de habilidades de tu rango: unas 900 llamadas a OpenDota por corrida (el tope gratis es de 3.000 al día)
cd $APP && exec flock -n $APP/.lock-hab $APP/venv/bin/python -u habilidades.py --partidas $APP/partidas.db --db $APP/habilidades.db --out $WEB/habilidades.json "\$@"
HAB
chmod +x "$APP/habilidades.sh"

# Todos los días a las 5:20 a. m. de TRAIN_TZ, convertido a la hora del LXC
T=$(TZ="$TRAIN_TZ" date -d "05:20" +%s)
echo "$(date -d "@$T" +%-M) $(date -d "@$T" +%-H) * * * root $APP/reentrenar.sh >> $LOG 2>&1" > /etc/cron.d/dota-draft
T=$((T + 3000))  # 50 minutos después, cuando ya terminó el modelo
echo "$(date -d "@$T" +%-M) $(date -d "@$T" +%-H) * * * root $APP/habilidades.sh >> $LOG 2>&1" >> /etc/cron.d/dota-draft
echo "10 4 * * * www-data /usr/bin/python3 $APP/gsi_server.py --db /var/lib/dota-draft/historial.db --respaldar /var/lib/dota-draft/copias >/dev/null 2>&1" > /etc/cron.d/dota-draft-copia
cat > /etc/logrotate.d/dota-draft <<ROT
$LOG {
    monthly
    rotate 3
    compress
    missingok
    notifempty
}
ROT

echo "==> Comprobación"
sleep 1
curl -fsS -o /dev/null "http://127.0.0.1:${PORT}/" && echo "    página: bien" || echo "    página: NO responde (revisa: systemctl status nginx)"
curl -fsS "http://127.0.0.1:${PORT}/gsi/state" >/dev/null && echo "    receptor: bien" || echo "    receptor: NO responde (revisa: systemctl status dota-draft-gsi)"

echo
echo "Página lista: http://${IP}:${PORT}"

# Qué versión quedó instalada, y conexión con GitHub para las próximas
if [ -d "$SRC/.git" ]; then
  git -c safe.directory="$SRC" -C "$SRC" rev-parse HEAD > "$APP/version"
else
  rm -f "$APP/version"
  dota-draft-actualizar --conectar || true
fi
if [ "${SKIP_TRAIN:-0}" = "1" ]; then
  echo "Se conserva el modelo actual. Para reentrenar ya: $APP/reentrenar.sh"
else
  echo "==> Descargando partidas All Pick de tu rango y entrenando (hasta unos 15 minutos)."
  echo "    La página ya funciona mientras tanto. Si ves HTTP 429, espera: reintenta solo."
  "$APP/reentrenar.sh" 2>&1 | tee -a "$LOG" || echo "No se pudo entrenar todavía; se vuelve a intentar cada día a las 5:20 a. m."
fi
if [ ! -s "$WEB/habilidades.json" ] && [ -s "$APP/partidas.db" ]; then
  echo "==> Orden de habilidades: se recoge en segundo plano (unos 25 minutos). Puedes cerrar esta ventana."
  systemd-run --quiet --collect --unit=dota-draft-habilidades /bin/bash -c "$APP/habilidades.sh >> $LOG 2>&1" || echo "    Se recogerá esta madrugada."
fi
cat <<FIN

En tu PC con Windows:
  1. Dota (solo la primera vez): copia http://${IP}:${PORT}/gamestate_integration_draft.cfg en
     ...\\steamapps\\common\\dota 2 beta\\game\\dota\\cfg\\gamestate_integration\\
     y agrega -gamestateintegration a las opciones de lanzamiento.
  2. Lector y overlay: descarga en una misma carpeta (reemplaza los anteriores)
     http://${IP}:${PORT}/lector.py
     http://${IP}:${PORT}/overlay.py   (opcional: la franja encima del juego)
     http://${IP}:${PORT}/iniciar-lector.bat
     y abre iniciar-lector.bat antes de jugar.

Para actualizar cuando haya cambios en GitHub, en este LXC:   dota-draft-actualizar
Registro del entrenamiento: $LOG
Historial de tus partidas (se conserva al actualizar): /var/lib/dota-draft/historial.db
Copias diarias del historial (las últimas 14): /var/lib/dota-draft/copias
FIN
