#!/bin/bash
set -e

# Load environment variables from the .env file. Check if the file exists first.
if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
else
  source ./.env
fi

# Container paths
SAVE_DIRECTORY=/opt/dragonwildsserver/RSDragonwilds/Saved
RELATIVE_CONFIG_PATH=Config/LinuxServer/DedicatedServer.ini
CONFIG_DIRECTORY=$(dirname "$RELATIVE_CONFIG_PATH")

# Create the mount point directory and config directory if they don't exist and 
HOST_MOUNT_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/

sudo mkdir -p "$HOST_MOUNT_DIRECTORY"
sudo mkdir -p "$HOST_MOUNT_DIRECTORY/$CONFIG_DIRECTORY"

# Copy the latest configuration file
sudo cp "./$(basename $RELATIVE_CONFIG_PATH)" "$HOST_MOUNT_DIRECTORY/$RELATIVE_CONFIG_PATH"

# Make the dragonwilds (1001) user the owner of the HOST_MOUNT_DIRECTORY and everything inside it.
sudo chown -R 1001:1001 "$HOST_MOUNT_DIRECTORY"

# Pull the specified image from the registry
docker pull $CONTAINER_IMAGE

# Run the container with the specified image and environment variables
docker run -d \
       --name $CONTAINER_NAME \
       -p $PORT_RANGE:$PORT_RANGE/udp \
       -p $PORT_RANGE:$PORT_RANGE/tcp \
       -v $HOST_MOUNT_DIRECTORY:$SAVE_DIRECTORY \
       --env-file .env \
       --restart unless-stopped \
       $CONTAINER_IMAGE