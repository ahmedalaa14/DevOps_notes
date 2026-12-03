#!/usr/bin/env bash
USER_ID= $(id -u)  # root user = 0
if [ "$USER_ID" -ne 0 ]; then
    echo "This script must be run as root. Exiting."
    exit 1
fi

echo "Running as root. Proceeding with the script."