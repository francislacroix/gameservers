#!/bin/bash
set -e

# Load environment variables from the .env file. Check if the file exists first.
if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
else
  source ./.env
fi

# Check if WORLD_PATH is set in the .env file, if not, set it to a default value
if [ -z "$WORLD_PATH" ]; then
  echo "Warning: WORLD_PATH is not set in the .env file. Using default value: /opt/terraria/Worlds"
  WORLD_PATH="/opt/terraria/Worlds"
fi

# Check if SERVER_PORT is set in the .env file, if not, set it to a default value
if [ -z "$SERVER_PORT" ]; then
  echo "Warning: SERVER_PORT is not set in the .env file. Using default value: 7777"
  SERVER_PORT=7777
fi

# Create the mount point directories if they don't exist. Use the last portion of WORLD_PATH as the directory name.
HOST_WORLD_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/$(basename $WORLD_PATH)
HOST_CONFIG_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/

mkdir -p "$HOST_WORLD_DIRECTORY"
mkdir -p "$HOST_CONFIG_DIRECTORY"

sudo chown -R 1001:1001 "$HOST_MOUNT_PATH/$CONTAINER_NAME"

# Copy the configuration file to the host config directory
sudo cp "./$(basename $CONFIG_PATH)" "$HOST_CONFIG_DIRECTORY/$(basename $CONFIG_PATH)"
sudo chown -R 1001:1001 "$HOST_CONFIG_DIRECTORY/$(basename $CONFIG_PATH)"

# Pull the specified image from the registry
docker pull $CONTAINER_IMAGE

# Run the container with the specified image and environment variables
docker run -d \
       --name $CONTAINER_NAME \
       -p $SERVER_PORT:$SERVER_PORT/udp \
       -p $SERVER_PORT:$SERVER_PORT/tcp \
       -v $HOST_WORLD_DIRECTORY:$WORLD_PATH \
       -v $HOST_CONFIG_DIRECTORY/$(basename $CONFIG_PATH):$CONFIG_PATH \
       --env-file .env \
       --restart unless-stopped \
       $CONTAINER_IMAGE