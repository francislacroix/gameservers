#!/bin/bash
set -e

# Prepare a named parameter for the server type
servertype=""
backupdir=""

# Get the named parameter
while getopts ":t:" opt; do
    case $opt in
        t) servertype="$OPTARG" ;;
        :) echo "Error: Option -$OPTARG requires an argument." >&2; exit 1 ;;
        \?) echo "Error: Invalid option -$OPTARG" >&2; exit 1 ;;
    esac
done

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

# Validate that the server has been downloaded and a .env file exists for the server type.
if [[ ! -d "servers/$servertype" ]]; then
    echo "Error: servers/$servertype not found. Download and configure the server." >&2
    exit 1
fi

if [[ ! -f "servers/$servertype/.env" ]]; then
    echo "Error: .env file not found for server type '$servertype'." >&2
    exit 1
fi

# Call the backup_server.sh script for the specified server type
bash "servers/$servertype/backup_server.sh" -b "$backupdir"
