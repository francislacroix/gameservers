#!/bin/bash
set -e

backupdir=""

# Get the named parameter
while getopts ":b:" opt; do
    case $opt in
        b) backupdir="$OPTARG" ;;
        :) echo "Error: Option -$OPTARG requires an argument." >&2; exit 1 ;;
        \?) echo "Error: Invalid option -$OPTARG" >&2; exit 1 ;;
    esac
done

# Validate backupdir exists and is a directory
if [[ -z "$backupdir" ]]; then
    echo "Error: The -b <backupdir> parameter is required." >&2
    exit 1
fi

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
    stoppedContainer=true
fi

# Copy the server data to the backup directory
echo "Backing up server data to $backupdir..."

cp -r "$HOST_MOUNT_DIRECTORY/$CONTAINER_NAME" "$backupdir"

# Restart the container if it was stopped
if [ "$stoppedContainer" = true ]; then
    echo "Restarting the container $CONTAINER_NAME..."
    docker start $CONTAINER_NAME
fi
