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
  echo "Warning: SAVE_DIRECTORY is not set in the .env file. Using default value: /home/valheim/.config/unity3d/IronGate/Valheim"
  SAVE_DIRECTORY="/home/valheim/.config/unity3d/IronGate/Valheim"
fi

# Create the mount point directory if it doesn't exist and give the valheim user ownership of it.
mkdir -p "$HOST_MOUNT_PATH/$CONTAINER_NAME"
sudo chown -R 1001:1001 "$HOST_MOUNT_PATH/$CONTAINER_NAME"

# Pull the specified image from the registry
docker pull $CONTAINER_IMAGE

# Run the container with the specified image and environment variables
docker run -d \
       --name $CONTAINER_NAME \
       -p $PORT_RANGE:$PORT_RANGE/udp \
       -v $HOST_MOUNT_PATH/$CONTAINER_NAME:$SAVE_DIRECTORY \
       --env-file .env \
       --restart unless-stopped \
       $CONTAINER_IMAGE