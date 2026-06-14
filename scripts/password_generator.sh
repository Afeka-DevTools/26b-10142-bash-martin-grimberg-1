#!/bin/bash

UPPER="A-Z"
LOWER="a-z"
DIGIT="0-9"
SPECIAL="!@#$%^&*()_+-="

char1=$(tr -dc "$UPPER" < /dev/urandom | head -c 1)
char2=$(tr -dc "$LOWER" < /dev/urandom | head -c 1)
char3=$(tr -dc "$DIGIT" < /dev/urandom | head -c 1)
char4=$(tr -dc "$SPECIAL" < /dev/urandom | head -c 1)

ALL_SETS="${UPPER}${LOWER}${DIGIT}${SPECIAL}"
remaining=$(tr -dc "$ALL_SETS" < /dev/urandom | head -c 6)

combined_pool="${char1}${char2}${char3}${char4}${remaining}"

PASSWORD=$(echo -n "$combined_pool" | fold -w1 | shuf | paste -sd "" -)

echo "=========================================="
echo "Generated Secure 10-Character Password:"
echo "=========================================="
echo -e "\e[34m$PASSWORD\e[0m"