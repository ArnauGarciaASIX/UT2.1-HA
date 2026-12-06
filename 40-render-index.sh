#!/bin/sh
# Genera l'index.html definitiu a partir de l'únic fitxer base.
# S'executa amb l'usuari sense privilegis de nginx abans d'engegar el servidor.
set -eu

# Variables que injecta Docker Swarm (veure stack/docker-stack.yml)
: "${NODE_NAME:=desconegut}"
: "${TASK_SLOT:=0}"

APP_NAME="web.${TASK_SLOT}"
case "$TASK_SLOT" in
    1) APP_COLOR="#1565c0" ;;   # blau
    2) APP_COLOR="#2e7d32" ;;   # verd
    3) APP_COLOR="#bf360c" ;;   # taronja fosc
    *) APP_COLOR="#455a64" ;;   # gris
esac

NODE_HOSTNAME="$(hostname)"
NODE_IP="$(hostname -i 2>/dev/null | awk '{print $1}')"
export APP_NAME APP_COLOR NODE_NAME NODE_HOSTNAME NODE_IP

envsubst '${APP_NAME} ${APP_COLOR} ${NODE_NAME} ${NODE_HOSTNAME} ${NODE_IP}' \
    < /opt/index.html.base \
    > /usr/share/nginx/html/index.html

echo "40-render-index.sh: pàgina generada per a ${APP_NAME} al node ${NODE_NAME} (${NODE_HOSTNAME}, ${NODE_IP})"
