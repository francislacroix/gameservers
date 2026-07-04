#!/bin/bash
set -e

# Set the path to the configuration file
CONFIG_PATH="/opt/enshrouded/enshrouded_server.json"

#Confirm mandatory environment variables are set
if [ -z "$ADMIN_PASSWORD" ]; then
  echo "Error: ADMIN_PASSWORD is not set."
  exit 1
fi

if [ -z "$FRIEND_PASSWORD" ]; then
  echo "Error: FRIEND_PASSWORD is not set."
  exit 1
fi

if [ -z "$GUEST_PASSWORD" ]; then
  echo "Error: GUEST_PASSWORD is not set."
  exit 1
fi

if [ -z "$VISITOR_PASSWORD" ]; then
  echo "Error: VISITOR_PASSWORD is not set."
  exit 1
fi

# Apply defaults for any unset or empty optional environment variables
SERVER_NAME="${SERVER_NAME:-Enshrouded Server}"
SAVE_DIRECTORY="${SAVE_DIRECTORY:-./savegame}"
LOG_DIRECTORY="${LOG_DIRECTORY:-./logs}"
SERVER_IP="${SERVER_IP:-0.0.0.0}"
SERVER_PORT="${SERVER_PORT:-15637}"
SLOT_COUNT="${SLOT_COUNT:-16}"


# Write the config file
cat > "$CONFIG_PATH" <<EOF
{
  "name": "${SERVER_NAME}",
  "saveDirectory": "${SAVE_DIRECTORY}",
  "logDirectory": "${LOG_DIRECTORY}",
  "ip": "${SERVER_IP}",
  "queryPort": ${SERVER_PORT},
  "slotCount": ${SLOT_COUNT},
  "tags": [],
  "voiceChatMode": "Proximity",
  "enableVoiceChat": false,
  "enableTextChat": false,
  "gameSettingsPreset": "Default",
  "gameSettings": {
    "playerHealthFactor": 1,
    "playerManaFactor": 1,
    "playerStaminaFactor": 1,
    "playerBodyHeatFactor": 1,
    "playerDivingTimeFactor": 1,
    "enableDurability": true,
    "enableStarvingDebuff": false,
    "foodBuffDurationFactor": 1,
    "fromHungerToStarving": 600000000000,
    "shroudTimeFactor": 1,
    "tombstoneMode": "AddBackpackMaterials",
    "enableGliderTurbulences": true,
    "weatherFrequency": "Normal",
    "fishingDifficulty": "Normal",
    "miningDamageFactor": 1,
    "plantGrowthSpeedFactor": 1,
    "resourceDropStackAmountFactor": 1,
    "factoryProductionSpeedFactor": 1,
    "perkUpgradeRecyclingFactor": 0.5,
    "perkCostFactor": 1,
    "experienceCombatFactor": 1,
    "experienceMiningFactor": 1,
    "experienceExplorationQuestsFactor": 1,
    "randomSpawnerAmount": "Normal",
    "aggroPoolAmount": "Normal",
    "enemyDamageFactor": 1,
    "enemyHealthFactor": 1,
    "enemyStaminaFactor": 1,
    "enemyPerceptionRangeFactor": 1,
    "bossDamageFactor": 1,
    "bossHealthFactor": 1,
    "threatBonus": 1,
    "pacifyAllEnemies": false,
    "tamingStartleRepercussion": "LoseSomeProgress",
    "dayTimeDuration": 1800000000000,
    "nightTimeDuration": 720000000000,
    "curseModifier": "Normal"
  },
  "userGroups": [
    {
      "name": "Admin",
      "password": "${ADMIN_PASSWORD}",
      "canKickBan": true,
      "canAccessInventories": true,
      "canEditWorld": true,
      "canEditBase": true,
      "canExtendBase": true,
      "reservedSlots": 0
    },
    {
      "name": "Friend",
      "password": "${FRIEND_PASSWORD}",
      "canKickBan": false,
      "canAccessInventories": true,
      "canEditWorld": true,
      "canEditBase": true,
      "canExtendBase": false,
      "reservedSlots": 0
    },
    {
      "name": "Guest",
      "password": "${GUEST_PASSWORD}",
      "canKickBan": false,
      "canAccessInventories": false,
      "canEditWorld": true,
      "canEditBase": false,
      "canExtendBase": false,
      "reservedSlots": 0
    },
    {
      "name": "Visitor",
      "password": "${VISITOR_PASSWORD}",
      "canKickBan": false,
      "canAccessInventories": false,
      "canEditWorld": false,
      "canEditBase": false,
      "canExtendBase": false,
      "reservedSlots": 0
    }
  ],
  "bans": []
}
EOF

echo "Config written to ${CONFIG_PATH}"

# Launch the server
exec wine /opt/enshrouded/enshrouded_server.exe
