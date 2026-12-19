#!/bin/bash
set -e

if [ "${EULA:-FALSE}" != "TRUE" ]; then
  echo "Error: Review the Minecraft EULA and set EULA=TRUE to start the server."
  exit 1
fi

SERVER_PORT="${SERVER_PORT:-25565}"
DATA_PATH="${DATA_PATH:-/opt/minecraft/data}"
MEMORY="${MEMORY:-2G}"

mkdir -p "$DATA_PATH"
cd "$DATA_PATH"
printf 'eula=true\n' > eula.txt

if grep -q '^server-port=' server.properties 2>/dev/null; then
  sed -i "s|^server-port=.*|server-port=$SERVER_PORT|" server.properties
else
  printf 'server-port=%s\n' "$SERVER_PORT" >> server.properties
fi

exec java -Xms1G "-Xmx$MEMORY" -jar /opt/minecraft/server.jar nogui