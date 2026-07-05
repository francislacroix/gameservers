#!/bin/bash
set -e

# Load environment variables from the .env file. Check if the file exists first.
if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
else
  source ./.env
fi

# Check if SAVE_DIRECTORY is set in the .env file, if not, set it to a default value
if [ -z "$SAVE_DIRECTORY" ]; then
  echo "Warning: SAVE_DIRECTORY is not set in the .env file. Using default value: /opt/enshrouded/savegame"
  SAVE_DIRECTORY="/opt/enshrouded/savegame"
fi

# Check if LOG_DIRECTORY is set in the .env file, if not, set it to a default value
if [ -z "$LOG_DIRECTORY" ]; then
  echo "Warning: LOG_DIRECTORY is not set in the .env file. Using default value: /opt/enshrouded/logs"
  LOG_DIRECTORY="/opt/enshrouded/logs"
fi

# Create the mount point directories if they don't exist. Use the last portion of SAVE_DIRECTORY and LOG_DIRECTORY as the directory names.
HOST_SAVE_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/$(basename $SAVE_DIRECTORY)
HOST_LOG_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/$(basename $LOG_DIRECTORY)
HOST_CONFIG_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/

mkdir -p "$HOST_SAVE_DIRECTORY"
mkdir -p "$HOST_LOG_DIRECTORY"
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
       -v $HOST_SAVE_DIRECTORY:$SAVE_DIRECTORY \
       -v $HOST_LOG_DIRECTORY:$LOG_DIRECTORY \
       -v $HOST_CONFIG_DIRECTORY/$(basename $CONFIG_PATH):$CONFIG_PATH \
       --env-file .env \
       --restart unless-stopped \
       $CONTAINER_IMAGE