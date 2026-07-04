#!/bin/bash
set -e

# If the environment variable SAVE_DIRECTORY exists and is not empty, override the entry from the config file
if [ -n "$SAVE_DIRECTORY" ]; then
  sed -i "s|^save_directory=.*|save_directory=$SAVE_DIRECTORY|" $CONFIG_PATH
fi

# If the environment variable LOG_DIRECTORY exists and is not empty, override the entry from the config file
if [ -n "$LOG_DIRECTORY" ]; then
  sed -i "s|^log_directory=.*|log_directory=$LOG_DIRECTORY|" $CONFIG_PATH
fi

# Launch the server
exec wine /opt/enshrouded/enshrouded_server.exe
