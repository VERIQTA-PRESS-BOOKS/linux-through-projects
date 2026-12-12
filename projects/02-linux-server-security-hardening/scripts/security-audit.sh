#!/usr/bin/env bash

set -u

section() {
    echo
    echo "=================================================="
    echo "$1"
    echo "=================================================="
}

section "LINUX SERVER SECURITY AUDIT"

echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"

section "OPERATING SYSTEM"

grep -E '^(NAME|VERSION|VERSION_ID)=' /etc/os-release

section "UID 0 ACCOUNTS"

awk -F: '$3 == 0 {print $1 ":" $3 ":" $7}' /etc/passwd

section "INTERACTIVE-SHELL ACCOUNTS"

getent passwd |
awk -F: '$7 ~ /(bash|sh|zsh)$/ {print $1 ":" $3 ":" $6 ":" $7}'

section "SUDO GROUP"

getent group sudo || true

section "LISTENING SOCKETS"

ss -tulpn 2>/dev/null || true

section "UFW STATUS"

if command -v ufw >/dev/null 2>&1; then
    ufw status verbose
else
    echo "UFW is not installed."
fi

section "SSH EFFECTIVE SECURITY SETTINGS"

if command -v sshd >/dev/null 2>&1; then
    sshd -T 2>/dev/null |
    grep -E \
      -e '^(permitrootlogin|passwordauthentication)' \
      -e '^(pubkeyauthentication|maxauthtries|x11forwarding)' ||
    true
else
    echo "sshd not found."
fi

section "SSH SERVICE"

systemctl is-active ssh 2>/dev/null || true
systemctl is-enabled ssh 2>/dev/null || true

section "SENSITIVE FILE PERMISSIONS"

for file in /etc/passwd /etc/shadow /etc/group /etc/gshadow; do
    if [[ -e "$file" ]]; then
        stat -c '%A %a %U %G %n' "$file"
    fi
done

section "TEMP DIRECTORY"

stat -c '%A %a %U %G %n' /tmp

section "APPARMOR"

if command -v aa-status >/dev/null 2>&1; then
    aa-status 2>/dev/null || true
else
    echo "aa-status not installed."
fi

section "AVAILABLE PACKAGE UPDATES"

apt list --upgradable 2>/dev/null || true

section "RECENT SSH LOGS"

journalctl -u ssh -n 20 --no-pager 2>/dev/null || true

section "AUDIT COMPLETE"
