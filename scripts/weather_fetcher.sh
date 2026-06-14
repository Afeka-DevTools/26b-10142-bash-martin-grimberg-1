#!/bin/bash

echo "=========================================="
echo "          Live Weather Fetcher            "
echo "=========================================="

if [ -n "$1" ]; then
    CITY="$1"
else
    read -p "Enter the name of the city: " CITY
fi

if [ -z "$CITY" ]; then
    echo -e "\e[31mError: City name cannot be empty.\e[0m"
    exit 1
fi

echo -e "\nFetching weather data for: \e[34m$CITY\e[0m...\n"

if ! curl -s "wttr.in/${CITY}?0&q"; then
    echo -e "\e[31mError: Failed to retrieve weather data. Please check your connection.\e[0m"
    exit 1
fi

echo "=========================================="
echo "Weather fetch complete."