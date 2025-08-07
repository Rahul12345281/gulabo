#!/bin/bash

# Colors
red="\033[1;91m"
green="\033[1;92m"
yellow="\033[1;93m"
cyan="\033[1;96m"
reset="\033[0m"

# Auto Update Checker
update_tool() {
  git clone https://github.com/Rahul12345281/gulabo-update 2>/dev/null
  if [[ -f "gulabo-update/version.txt" ]]; then
    new_version=$(cat gulabo-update/version.txt)
    current_version=$(cat version.txt)
    if [[ "$new_version" != "$current_version" ]]; then
      echo -e "${yellow}[!] Update available! Downloading...${reset}"
      cp gulabo-update/gulabo.sh gulabo.sh
      cp gulabo-update/version.txt version.txt
      echo -e "${green}[✔] Updated to version $new_version${reset}"
      sleep 1
    fi
    rm -rf gulabo-update
  fi
}

# Banner
banner() {
  clear
  echo -e "${red}"
  echo "   ▄████  ▄▄▄       ██▀███   ▒█████   ▄▄▄▄    ▒█████   "
  echo "  ██▒ ▀█▒▒████▄    ▓██ ▒ ██▒▒██▒  ██▒▓█████▄ ▒██▒  ██▒ "
  echo " ▒██░▄▄▄░▒██  ▀█▄  ▓██ ░▄█ ▒▒██░  ██▒▒██▒ ▄██▒██░  ██▒ "
  echo " ░▓█  ██▓░██▄▄▄▄██ ▒██▀▀█▄  ▒██   ██░▒██░█▀  ▒██   ██░ "
  echo " ░▒▓███▀▒ ▓█   ▓██▒░██▓ ▒██▒░ ████▓▒░░▓█  ▀█▓░ ████▓▒░ "
  echo "  ░▒   ▒  ▒▒   ▓▒█░░ ▒▓ ░▒▓░░ ▒░▒░▒░ ░▒▓███▀▒░ ▒░▒░▒░  "
  echo "   ░   ░   ▒   ▒▒ ░  ░▒ ░ ▒░  ░ ▒ ▒░ ▒░▒   ░   ░ ▒ ▒░  "
  echo " ░ ░   ░   ░   ▒     ░░   ░ ░ ░ ░ ▒   ░    ░ ░ ░ ░ ▒   "
  echo "       ░       ░  ░   ░         ░ ░   ░          ░ ░   "
  echo -e "${cyan}                 Coded by Rahul12345281${reset}"
  echo
}

# Main Menu
main_menu() {
  banner
  echo -e "${yellow}============================================================${reset}"
  echo -e "${green}[1]${reset} Run Zphisher"
  echo -e "${green}[2]${reset} Run Seeker (Location Capture)"
  echo -e "${green}[3]${reset} Run SayCheese (Camera Access)"
  echo -e "${green}[4]${reset} Phone Access (Payload/IP Tracker)"
  echo -e "${green}[5]${reset} Custom Hacker Tool"
  echo -e "${green}[99]${reset} About"
  echo -e "${green}[00]${reset} Exit"
  echo -e "${yellow}============================================================${reset}"
  echo -ne "${cyan}[-] Select an option : ${reset}"
  read choice

  case $choice in
    1)
      echo -e "${cyan}[~] Cloning Zphisher...${reset}"
      git clone https://github.com/htr-tech/zphisher
      cd zphisher && bash zphisher.sh
      ;;
    2)
      echo -e "${cyan}[~] Cloning Seeker...${reset}"
      git clone https://github.com/thewhiteh4t/seeker
      cd seeker && bash seeker.sh
      ;;
    3)
      echo -e "${cyan}[~] Cloning SayCheese...${reset}"
      git clone https://github.com/thewhiteh4t/saycheese
      cd saycheese && bash saycheese.sh
      ;;
    4)
      echo -e "${cyan}[~] Cloning IP Tracker...${reset}"
      git clone https://github.com/thelinuxchoice/trackip
      cd trackip && bash trackip.sh
      ;;
    5)
      echo -e "${cyan}[~] Coming soon: Your own Custom Hacker Tool modules!${reset}"
      sleep 2
      main_menu
      ;;
    99)
      echo -e "${green}[✔] Gulabo tool created by Rahul12345281 on GitHub${reset}"
      sleep 2
      main_menu
      ;;
    00)
      echo -e "${red}[!] Exiting...${reset}"
      exit
      ;;
    *)
      echo -e "${red}[!] Invalid option!${reset}"
      sleep 1
      main_menu
      ;;
  esac
}

# Run Everything
update_tool
main_menu
