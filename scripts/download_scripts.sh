set -e

# Download the scripts from the GitHub repository
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/backup_all_servers.sh
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/backup_server.sh
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/download_server.sh
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/start_server.sh
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/stop_server.sh
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/upgrade_server.sh