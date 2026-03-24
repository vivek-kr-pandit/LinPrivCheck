#!/bin/bash

# ===== COLORS =====
RED="\e[1;31m"
GREEN="\e[1;32m"
YELLOW="\e[1;33m"
BLUE="\e[1;34m"
CYAN="\e[1;36m"
RESET="\e[0m"

# ===== BANNER =====
echo -e "${GREEN}"
echo " _     _       ____       _        ____ _               _    "
echo "| |   (_)_ __ |  _ \ _ __(_)_   __/ ___| |__   ___  ___| | __"
echo "| |   | | '_ \| |_) | '__| \ \ / / |   | '_ \ / _ \/ __| |/ /"
echo "| |___| | | | |  __/| |  | |\ V /| |___| | | |  __/ (__|   < "
echo "|_____|_|_| |_|_|   |_|  |_| \_/  \____|_| |_|\___|\___|_|\_\\"
echo
echo -e "         LinPrivCheck - Privilege Escalation Scanner ${RESET}"
echo

# ===== HELPER =====
section() {
    echo -e "\n${RED}[+] $1${RESET}"
    echo "========================================================"
}

cmd() {
    echo -e "\n${CYAN}[*] $1${RESET}"
    eval "$1 2>/dev/null"
}

# ===== SYSTEM INFO =====
section "System Information"
cmd "whoami"
cmd "id"
cmd "hostname"
cmd "uname -a"
cmd "cat /etc/*-release"

# ===== SUDO =====
section "Sudo Permissions"
cmd "sudo -l"

# ===== SUID FILES =====
section "SUID Binaries"
cmd "find / -perm -4000 -type f 2>/dev/null"

# ===== CAPABILITIES =====
section "Capabilities"
cmd "getcap -r / 2>/dev/null"

# ===== WRITABLE FILES =====
section "Sensitive File Permissions"
ls -la /etc/passwd /etc/shadow /etc/sudoers 2>/dev/null

# ===== WRITABLE DIRECTORIES =====
section "World Writable Directories"
cmd "find / -writable -type d 2>/dev/null | head -n 50"

# ===== PATH =====
section "PATH Variable"
echo -e "${YELLOW}$PATH${RESET}"

# ===== CRON JOBS =====
section "Cron Jobs"
cmd "crontab -l"
cmd "ls -al /etc/cron*"
cmd "cat /etc/crontab"
cmd "cat /etc/anacrontab"

# ===== RUNNING PROCESSES =====
section "Running Processes"
cmd "ps aux | head -n 20"

# ===== NETWORK =====
section "Network Info"
cmd "ip a"
cmd "netstat -tulnp"

# ===== KERNEL =====
section "Kernel Info"
cmd "cat /proc/version"
cmd "uname -mrs"

# ===== INTERESTING FILES =====
section "Interesting Files \(Quick Search\)"
cmd "find / -name '*.conf' 2>/dev/null | head -n 20"
cmd "find / -name '*.log' 2>/dev/null | head -n 20"

# ===== DONE =====
echo -e "\n${GREEN}Scan Complete..."
