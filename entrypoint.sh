#!/bin/bash
# Тот же запуск, что в pterodactyl/yolks: Wings передаёт строку запуска в $STARTUP.
cd /home/container || exit 1
INTERNAL_IP=$(ip route get 1 | awk '{print $(NF-2);exit}')
export INTERNAL_IP
java -version
MODIFIED_STARTUP=$(echo -e "${STARTUP}" | sed -e 's/{{/${/g' -e 's/}}/}/g')
echo -e "\033[1m\033[33mcontainer@pterodactyl~ \033[0m${MODIFIED_STARTUP}"
eval ${MODIFIED_STARTUP}
