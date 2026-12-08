#!/bin/bash
TARGET=$(( ( RANDOM % 50 ) + 1 ))
MAX_LIVES=6
LIVES=$MAX_LIVES

GREEN='\033[0;32m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=== FIREWALL BREACH v2.0 ===${NC}"
echo "Bypass port (1-50) before intrusion detection locks you out."

while [[ $LIVES -gt 0 ]]; do
    echo -e "\n[Firewall Integrity: ${LIVES}/${MAX_LIVES}]"
    read -p "Enter port: " GUESS

    if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
        echo -e "${RED}[!] Invalid packet. Enter numbers only.${NC}"
        continue
    fi

    if [[ $GUESS -eq $TARGET ]]; then
        echo -e "${GREEN}[+] ACCESS GRANTED! Port $TARGET breached.${NC}"
        exit 0
    elif [[ $GUESS -lt $TARGET ]]; then
        echo "[-] Port too low. Try higher."
    else
        echo "[-] Port too high. Try lower."
    fi
    ((LIVES--))
done

echo -e "${RED}[X] CONNECTION TERMINATED. Trace complete. The open port was $TARGET.${NC}"
