#!/bin/bash
set -e

# Load environment variables from the .env file. Check if the file exists first.
if [ ! -f ./.env ]; then
  echo "Error: .env file not found. Please ensure the .env file exists in the current directory."
  exit 1
else
  source ./.env
fi

# Stop the container if it is running
if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
    echo "Stopping the container $CONTAINER_NAME..."
    docker stop $CONTAINER_NAME
    docker rm $CONTAINER_NAME
else
    echo "Container $CONTAINER_NAME is not running."
fi