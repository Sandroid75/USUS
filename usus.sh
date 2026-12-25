#!/bin/bash
## Copyleft 1991-2026 by Sandroid75 (L)

# Exit immediately in case of critical errors
set -e

# Defining Colors for text output if we are in a TTY
if [[ -t 1 ]]; then
    red=$( tput setaf 1 );
    yellow=$( tput setaf 3 );
    green=$( tput setaf 2 );
    normal=$( tput sgr 0 );
fi

# Verify that the script is run with root privileges (sudo)
if [ "$EUID" -ne 0 ]; then
  echo "${red}[-] Error: This script must be run with root privileges (use sudo).${normal}" >&2
  exit 1
fi

# Defining Header
HEADER="
$(basename "$0") Copyleft (L) 2025 Sandroid75
This script update, upgrade, and clean up your Ubuntu system.
You can use, modify and run this script at your own risk with ABSOLUTELY NO WARRANTY!!!"

echo "${red}$HEADER${normal}"

echo "${green}===================================================="
echo "[+] Starting system maintenance on Ubuntu Server"
echo "    Date and time: $(date)"
echo "====================================================${normal}"

# 1. Package index update
echo -e "${yellow}\n[*] 1/5 - Updating package index (apt update)...${normal}"
apt update -y

# 2. Complete system upgrade
echo -e "${yellow}\n[*] 2/5 - Performing full system upgrade (apt full-upgrade)...${normal}"
apt full-upgrade -y

# 3. Removal of orphan packages and related configurations
echo -e "${yellow}\n[*] 3/5 - Removing obsolete packages and orphan dependencies (autoremove --purge)...${normal}"
apt autoremove --purge -y

# 4. Removal of residual configuration files from already uninstalled packages (rc state)
echo -e "${yellow}\n[*] 4/5 - Cleaning up residual configuration files (apt purge)...${normal}"
RESIDUAL_PACKAGES=$(dpkg -l | awk '/^rc/ {print $2}')
if [ -n "$RESIDUAL_PACKAGES" ]; then
  apt purge -y $RESIDUAL_PACKAGES
else
  echo "${green}[✓] No residual configuration files found.${normal}"
fi

# 5. Cleanup of downloaded package cache
echo -e "${yellow}\n[*] 5/5 - Cleaning apt cache (apt clean)...${normal}"
apt clean

echo -e "${green}\n===================================================="
echo "[+] Maintenance completed successfully!"
echo "====================================================${normal}"

# Check if a system reboot is required
if [ -f /var/run/reboot-required ]; then
  echo "${red}[!] WARNING: System restart required (kernel/base libraries update).${normal}"
else
  echo "${green}[✓] No reboot necessary. The system is up to date and clean.${normal}"
fi
