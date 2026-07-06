#!/bin/bash
set -e

# Download the servers.json file from the GitHub repository
curl -fsSL -O https://raw.githubusercontent.com/francislacroix/gameservers/refs/heads/main/servers/servers.json

# Prepare a named parameter for the server type
servertype=""

# Get the named parameter
while getopts ":t:" opt; do
    case $opt in
        t) servertype="$OPTARG" ;;
        :) echo "Error: Option -$OPTARG requires an argument." >&2; exit 1 ;;
        \?) echo "Error: Invalid option -$OPTARG" >&2; exit 1 ;;
    esac
done

# Validate required parameters
if [[ -z "$servertype" ]]; then
    echo "Error: The -t <servertype> parameter is required." >&2
    exit 1
fi

# Find the server entry in servers.json and extract the files list
mapfile -t server_files < <(
    jq -r --arg target "$servertype" '.[] | select(.server == $target) | .files[]' servers.json
)

if [[ ${#server_files[@]} -eq 0 ]]; then
    echo "Error: Server type '$servertype' not found in servers.json or no files were listed." >&2
    exit 1
fi

# Create a directory for the server type if it doesn't exist
mkdir -p "servers/$servertype"
cd "servers/$servertype"

# Download each file listed for the selected server type
filestoignore=("Dockerfile" "entrypoint.sh")

for file_url in "${server_files[@]}"; do
    filename=$(basename "$file_url")

    if [[ ! " ${filestoignore[@]} " =~ " ${filename} " ]]; then
        curl -fsSL -O "$file_url"
    fi
done

# Find the shared_files directory and copy the files to the server type directory
mapfile -t shared_files < <(
    jq -r '.[] | select(.server == "shared_files") | .files[]' servers.json
)

if [[ ${#shared_files[@]} -eq 0 ]]; then
    echo "Error: No shared files found in servers.json." >&2
    exit 1
fi

# Download each shared file listed in servers.json
for file_url in "${shared_files[@]}"; do
    curl -fsSL -O "$file_url"
done

# For each ".sh" file in the server type directory, make it executable
for script in *.sh; do
    if [[ -f "$script" ]]; then
        chmod +x "$script"
    fi
done