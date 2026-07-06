set -e

# Prepare a named parameter for the server type
scriptType=""

# Get the named parameter
while getopts ":t:" opt; do
    case $opt in
        t) scriptType="$OPTARG" ;;
        :) echo "Error: Option -$OPTARG requires an argument." >&2; exit 1 ;;
        \?) echo "Error: Invalid option -$OPTARG" >&2; exit 1 ;;
    esac
done

# Validate required parameters
if [[ -z "$scriptType" ]]; then
    echo "Error: The -t <scriptType> parameter is required." >&2
    exit 1
fi

# Download the scripts from the GitHub repository
if [[ "$scriptType" == "server_management" ]]; then
    mkdir -p server_management
    cd server_management
    
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/backup_all_servers.sh
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/backup_server.sh
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/download_server.sh
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/start_server.sh
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/stop_server.sh
    curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/scripts/server_management/upgrade_server.sh
fi