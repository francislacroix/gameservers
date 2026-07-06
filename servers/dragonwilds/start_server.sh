#!/bin/bash
set -e

# Load environment variables from the .env file. Check if the file exists first.
if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
else
  source ./.env
fi

# Create the mount point directory if it doesn't exist and give the dragonwilds (1001) user ownership of the directory.
HOST_MOUNT_DIRECTORY=$HOST_MOUNT_PATH/$CONTAINER_NAME/

sudo mkdir -p "$HOST_MOUNT_DIRECTORY"
sudo chown -R 1001:1001 "$HOST_MOUNT_DIRECTORY"

# Copy the configuration file to the root of the host directory and make the dragonwilds (1001) user the owner of the file.
sudo cp "./$(basename $CONFIG_PATH)" "$HOST_MOUNT_DIRECTORY/$(basename $CONFIG_PATH)"
sudo chown -R 1001:1001 "$HOST_MOUNT_DIRECTORY/$(basename $CONFIG_PATH)"

# Pull the specified image from the registry
docker pull $CONTAINER_IMAGE

# Run the container with the specified image and environment variables
docker run -d \
       --name $CONTAINER_NAME \
       -p $PORT_RANGE:$PORT_RANGE/udp \
       -p $PORT_RANGE:$PORT_RANGE/tcp \
       -v $HOST_MOUNT_DIRECTORY:/opt/dragonwildsserver/RSDragonwilds/Saved \
       -v $HOST_MOUNT_DIRECTORY/$(basename $CONFIG_PATH):$CONFIG_PATH \
       --env-file .env \
       --restart unless-stopped \
       $CONTAINER_IMAGE