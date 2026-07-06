#!/bin/bash
set -e

# Override the server port if the environment variable SERVER_PORT exists and is not empty
if [ -n "$SERVER_PORT" ]; then
  sed -i "s|^server_port=.*|server_port=$SERVER_PORT|" $CONFIG_PATH
fi

# Launch the server
exec ./TerrariaServer -config $CONFIG_PATH
