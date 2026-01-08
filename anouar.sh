#!/bin/bash

# Kleuren
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Banner
clear
echo -e "${CYAN}"
cat << "EOF"
    ___                                
   /   |  ____  ____  __  ______ ______
  / /| | / __ \/ __ \/ / / / __ `/ ___/
 / ___ |/ / / / /_/ / /_/ / /_/ / /    
/_/  |_/_/ /_/\____/\__,_/\__,_/_/     
                                        
EOF
echo -e "${NC}"
echo -e "${GREEN}[*]${NC} Tool Created By: ${RED}Anouar${NC}"
echo -e "${GREEN}[*]${NC} Version: ${YELLOW}1.0${NC}"
echo ""
echo -e "${YELLOW}================================${NC}"
echo -e "${CYAN}[01]${NC} Instagram"
echo -e "${CYAN}[02]${NC} Facebook"
echo -e "${CYAN}[03]${NC} Twitter"
echo -e "${CYAN}[00]${NC} Exit"
echo -e "${YELLOW}================================${NC}"
echo ""

# Functie voor fake loading
loading() {
    echo -ne "${GREEN}[$1]${NC} "
    for i in {1..20}; do
        echo -n "▓"
        sleep 0.1
    done
    echo -e " ${GREEN}Done!${NC}"
}

# Functie voor random wachtwoord
generate_password() {
    local length=12
    tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c $length
}

# Hoofdmenu
read -p "$(echo -e ${CYAN}[?]${NC} Select an option: )" choice

case $choice in
    1|01)
        echo ""
        echo -e "${GREEN}[+]${NC} Instagram Selected"
        echo ""
        read -p "$(echo -e ${YELLOW}[?]${NC} Enter target username: )" username
        
        if [ -z "$username" ]; then
            echo -e "${RED}[!]${NC} Username cannot be empty!"
            exit 1
        fi
        
        echo ""
        loading "Connecting to Instagram servers"
        sleep 0.5
        loading "Searching for user: @$username"
        sleep 0.5
        loading "User found! Extracting data"
        sleep 0.5
        loading "Bypassing security protocols"
        sleep 0.5
        loading "Decrypting password hash"
        sleep 1
        
        password=$(generate_password)
        
        echo ""
        echo -e "${GREEN}================================${NC}"
        echo -e "${GREEN}[+] HACK SUCCESSFUL!${NC}"
        echo -e "${GREEN}================================${NC}"
        echo -e "${CYAN}Username:${NC} @$username"
        echo -e "${CYAN}Password:${NC} $password"
        echo -e "${GREEN}================================${NC}"
        echo ""
        echo -e "${YELLOW}[*]${NC} Note: This is a prank tool for entertainment only!"
        ;;
        
    2|02)
        echo ""
        echo -e "${GREEN}[+]${NC} Facebook Selected"
        echo ""
        read -p "$(echo -e ${YELLOW}[?]${NC} Enter target username/email: )" username
        
        if [ -z "$username" ]; then
            echo -e "${RED}[!]${NC} Username cannot be empty!"
            exit 1
        fi
        
        echo ""
        loading "Connecting to Facebook servers"
        sleep 0.5
        loading "Locating user profile"
        sleep 0.5
        loading "Extracting credentials"
        sleep 1
        
        password=$(generate_password)
        
        echo ""
        echo -e "${GREEN}================================${NC}"
        echo -e "${GREEN}[+] HACK SUCCESSFUL!${NC}"
        echo -e "${GREEN}================================${NC}"
        echo -e "${CYAN}Account:${NC} $username"
        echo -e "${CYAN}Password:${NC} $password"
        echo -e "${GREEN}================================${NC}"
        echo ""
        echo -e "${YELLOW}[*]${NC} Note: This is a prank tool for entertainment only!"
        ;;
        
    3|03)
        echo ""
        echo -e "${GREEN}[+]${NC} Twitter Selected"
        echo ""
        read -p "$(echo -e ${YELLOW}[?]${NC} Enter target username: )" username
        
        if [ -z "$username" ]; then
            echo -e "${RED}[!]${NC} Username cannot be empty!"
            exit 1
        fi
        
        echo ""
        loading "Connecting to Twitter API"
        sleep 0.5
        loading "Finding @$username"
        sleep 0.5
        loading "Cracking password"
        sleep 1
        
        password=$(generate_password)
        
        echo ""
        echo -e "${GREEN}================================${NC}"
        echo -e "${GREEN}[+] HACK SUCCESSFUL!${NC}"
        echo -e "${GREEN}================================${NC}"
        echo -e "${CYAN}Username:${NC} @$username"
        echo -e "${CYAN}Password:${NC} $password"
        echo -e "${GREEN}================================${NC}"
        echo ""
        echo -e "${YELLOW}[*]${NC} Note: This is a prank tool for entertainment only!"
        ;;
        
    0|00)
        echo -e "${RED}[!]${NC} Exiting..."
        exit 0
        ;;
        
    *)
        echo -e "${RED}[!]${NC} Invalid option!"
        exit 1
        ;;
esac

echo ""