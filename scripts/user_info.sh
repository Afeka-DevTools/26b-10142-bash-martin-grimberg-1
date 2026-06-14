#!/bin/bash

echo "=========================================="
echo "         Current User Information         "
echo "=========================================="

echo "Extracting system environment metrics..."
echo "------------------------------------------"

CURRENT_USER=$(whoami)
HOME_DIR=$HOME
CURRENT_SHELL=$SHELL


USER_GROUPS=$(id -Gn)


echo -e "Username:       \e[32m$CURRENT_USER\e[0m"
echo -e "Home Directory: \e[34m$HOME_DIR\e[0m"
echo -e "Current Shell:  \e[35m$CURRENT_SHELL\e[0m"
echo -e "User Groups:    $USER_GROUPS"

echo "------------------------------------------"
echo "System query complete."