#!/bin/bash

echo "=========================================="
echo "         TCP Port Scanner (Bash)          "
echo "=========================================="

read -p "Enter target IP or Hostname (e.g., 127.0.0.1): " TARGET

if [ -z "$TARGET" ]; then
    TARGET="127.0.0.1"
fi

PORTS=(22 80 443 3306 5432)

echo "Scanning $TARGET for common open ports..."
echo "------------------------------------------"

for PORT in "${PORTS[@]}"; do
    (timeout 1 bash -c "cat < /dev/null > /dev/tcp/$TARGET/$PORT") 2>/dev/null

    if [ $? -eq 0 ]; then
        echo -e "Port $PORT: \e[32mOPEN\e[0m"
    else
        echo -e "Port $PORT: \e[31mCLOSED\e[0m"
    fi
done

echo "------------------------------------------"
echo "Scan complete."