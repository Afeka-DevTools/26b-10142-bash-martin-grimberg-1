#!/bin/bash

LOG_FILE="internet_status.log"

CURRENT_TIME=$(date "+%Y-%m-%d %H:%M:%S")

TARGET="8.8.8.8"

echo "=========================================="
echo "Checking internet connectivity..."
echo "=========================================="


if ping -c 1 -W 2 $TARGET > /dev/null 2>&1; then
    MESSAGE="[$CURRENT_TIME] SUCCESS: Internet connection is active."
    echo -e "\e[32m$MESSAGE\e[0m"
else
    MESSAGE="[$CURRENT_TIME] FAILURE: No internet connection detected."
    echo -e "\e[31m$MESSAGE\e[0m"
fi


echo "$MESSAGE" >> "$LOG_FILE"
echo "Result has been logged to '$LOG_FILE'."