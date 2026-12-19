#!/bin/bash
set -e

if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
fi

source ./.env

CONTAINER_IMAGE="${CONTAINER_IMAGE:-minecraft-server:latest}"
CONTAINER_NAME="${CONTAINER_NAME:-minecraft}"
SERVER_PORT="${SERVER_PORT:-25565}"
DATA_PATH="${DATA_PATH:-/opt/minecraft/data}"
HOST_MOUNT_PATH="${HOST_MOUNT_PATH:-/gameservermounts}"
HOST_DATA_DIRECTORY="$HOST_MOUNT_PATH/$CONTAINER_NAME/data"

sudo mkdir -p "$HOST_DATA_DIRECTORY"
sudo chown -R 1001:1001 "$HOST_MOUNT_PATH/$CONTAINER_NAME"

docker pull "$CONTAINER_IMAGE"

docker run -d \
       --name "$CONTAINER_NAME" \
       -p "$SERVER_PORT:$SERVER_PORT/tcp" \
       -v "$HOST_DATA_DIRECTORY:$DATA_PATH" \
       --env-file .env \
       --restart unless-stopped \
       "$CONTAINER_IMAGE"