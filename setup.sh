#!/data/data/com.termux/files/usr/bin/bash

# Colors
RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
NC='\033[0m'

clear
echo -e "${CYAN}"
echo "=================================================="
echo "         UTILITY TERMUX - SETUP & FIXER           "
echo "             Created by Empire⁴⁴⁴                 "
echo "=================================================="
echo -e "${NC}"

show_menu() {
    echo -e "${WHITE}Select an option:${NC}"
    echo -e "${CYAN}[1]${NC} Full Auto Setup (Storage + Update + All Packages)"
    echo -e "${CYAN}[2]${NC} Setup Storage Permission Only"
    echo -e "${CYAN}[3]${NC} Fix Broken Packages & Repository Errors"
    echo -e "${CYAN}[4]${NC} Install Coding & Dev Tools (Python, Node.js, Clang, Git)"
    echo -e "${CYAN}[5]${NC} Install Media & Network Tools (FFmpeg, Wget, Curl, Zip)"
    echo -e "${CYAN}[6]${NC} System Info & Check Installed Tools"
    echo -e "${RED}[0]${NC} Exit"
    echo ""
    read -p "Enter choice [0-6]: " choice
}

setup_storage() {
    echo -e "\n${YELLOW}[*] Requesting Storage Permission...${NC}"
    termux-setup-storage
    sleep 2
    echo -e "${GREEN}[+] Storage permission requested! Allow popup if asked.${NC}\n"
}

fix_repos() {
    echo -e "\n${YELLOW}[*] Fixing DPKG & Broken Packages...${NC}"
    dpkg --configure -a
    apt --fix-broken install -y
    echo -e "${YELLOW}[*] Updating & Upgrading Repositories...${NC}"
    yes | pkg update -y
    yes | pkg upgrade -y
    pkg clean
    echo -e "${GREEN}[+] Repositories and packages fixed!${NC}\n"
}

install_dev() {
    echo -e "\n${YELLOW}[*] Installing Coding & Dev Packages...${NC}"
    pkg install -y git python python-pip nodejs clang make cmake nano vim openssh
    pip install --upgrade pip colorama rich requests
    echo -e "${GREEN}[+] Dev tools installed successfully!${NC}\n"
}

install_media() {
    echo -e "\n${YELLOW}[*] Installing Media & Utility Packages...${NC}"
    pkg install -y ffmpeg wget curl zip unzip tar jq tree htop neofetch
    echo -e "${GREEN}[+] Media & utility tools installed!${NC}\n"
}

check_info() {
    echo -e "\n${CYAN}--- System & Tool Status ---${NC}"
    for cmd in git python node clang ffmpeg wget curl zip; do
        if command -v $cmd &> /dev/null; then
            echo -e "${GREEN}[INSTALLED]${NC} $cmd -> $($cmd --version 2>&1 | head -n 1)"
        else
            echo -e "${RED}[MISSING]${NC}   $cmd"
        fi
    done
    echo ""
}

while true; do
    show_menu
    case $choice in
        1)
            setup_storage
            fix_repos
            install_dev
            install_media
            echo -e "${GREEN}==================================================${NC}"
            echo -e "${GREEN}   ALL SETUP COMPLETE! TERMUX IS READY TO USE.    ${NC}"
            echo -e "${GREEN}==================================================${NC}\n"
            ;;
        2) setup_storage ;;
        3) fix_repos ;;
        4) install_dev ;;
        5) install_media ;;
        6) check_info ;;
        0)
            echo -e "${CYAN}Exiting Utility_Termux. Happy Coding!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}[!] Invalid option. Try again.${NC}\n"
            ;;
    esac
done
