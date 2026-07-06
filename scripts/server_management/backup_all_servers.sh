#!/bin/bash
set -e

# Prepare a named parameter for the backup directory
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

# For each server type in the servers directory, call the backup_server.sh script
for server in servers/*; do
    if [[ -d "$server" ]]; then
        servertype=$(basename "$server")
        echo "Backing up server type: $servertype"
        bash "scripts/backup_server.sh" -t "$servertype" -b "$backupdir"
    fi
done
