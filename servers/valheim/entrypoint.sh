#!/bin/bash
set -e

#Confirm mandatory environment variables are set
if [ -z "$SERVER_PASSWORD" ]; then
  echo "Error: SERVER_PASSWORD is not set."
  exit 1
fi

# Apply defaults for any unset or empty optional environment variables
SERVER_NAME="${SERVER_NAME:-Valheim Server}"
SERVER_PORT="${SERVER_PORT:-2456}"
SERVER_PUBLIC="${SERVER_PUBLIC:-1}"
SERVER_CROSSPLAY="${SERVER_CROSSPLAY:--crossplay}"
WORLD_NAME="${WORLD_NAME:-Dedicated}"
WORLD_PRESET="${WORLD_PRESET:-Normal}"
SAVE_DIRECTORY="${SAVE_DIRECTORY:-~/.config/unity3d/IronGate/Valheim}"

# Apply blank defaults for any unset or empty modifier environment variables
MODIFIER_COMBAT="${MODIFIER_COMBAT:-}"
MODIFIER_DEATH_PENALTY="${MODIFIER_DEATH_PENALTY:-}"
MODIFIER_RESOURCES="${MODIFIER_RESOURCES:-}"
MODIFIER_RAIDS="${MODIFIER_RAIDS:-}"
MODIFIER_PORTALS="${MODIFIER_PORTALS:-}"

# Build modifier arguments only for non-empty MODIFIER_* values
modifier_args=""

for modifier_var in ${!MODIFIER_@}; do
  modifier_value="${!modifier_var}"

  if [ -n "$modifier_value" ]; then
    modifier_name="${modifier_var#MODIFIER_}"
    modifier_name="$(echo "$modifier_name" | tr '[:upper:]' '[:lower:]' | tr '_' '-')"
    modifier_args="$modifier_args -modifier $modifier_name $modifier_value"
  fi
done

# Apply a blank value to the parameters override variable if it is unset or empty
PARAMETERS_OVERRIDE="${PARAMETERS_OVERRIDE:-}"

# Update the launch server script with the environment variables
if [ -n "$PARAMETERS_OVERRIDE" ]; then
  sed -i "s|^./valheim_server.x86_64.*|./valheim_server.x86_64 $PARAMETERS_OVERRIDE|g" start_server.sh
else
  sed -i "s|^./valheim_server.x86_64.*|./valheim_server.x86_64 \
  -name \"$SERVER_NAME\" \
  -port $SERVER_PORT \
  -world \"$WORLD_NAME\" \
  -password \"$SERVER_PASSWORD\" \
  -public $SERVER_PUBLIC \
  $SERVER_CROSSPLAY \
  $modifier_args|g" \
  start_server.sh
fi

# Launch the server
exec ./start_server.sh