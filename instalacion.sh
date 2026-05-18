#!/bin/bash
green='\033[0;32m'
bold='\033[1m'
reset='\e[0m'

echo -e "${bold}[i] Instalando el binario.${reset}"
wget -q https://raw.githubusercontent.com/l-craft-l/Deploymachine/refs/heads/main/deploymachine
chmod +x deploymachine
mv deploymachine ~/.local/bin/

echo -e "${green}[!] Instalacion completa.${reset}"
deploymachine
