#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-baselines/system-baseline.txt}"

mkdir -p "$(dirname "$OUT")"

{
    echo "=== TIMESTAMP ==="
    date --iso-8601=seconds

    echo
    echo "=== HOST ==="
    hostnamectl

    echo
    echo "=== KERNEL ==="
    uname -a

    echo
    echo "=== CPU ==="
    lscpu

    echo
    echo "=== MEMORY ==="
    free -h
    cat /proc/meminfo

    echo
    echo "=== BLOCK DEVICES ==="
    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS,ROTA

    echo
    echo "=== FILESYSTEMS ==="
    df -hT

    echo
    echo "=== NETWORK ==="
    ip -br addr
    ip route

    echo
    echo "=== LOAD ==="
    uptime

    echo
    echo "=== PSI CPU ==="
    if [[ -r /proc/pressure/cpu ]]; then
        cat /proc/pressure/cpu
    else
        printf '%s\n' 'Unavailable: /proc/pressure/cpu'
    fi

    echo
    echo "=== PSI MEMORY ==="
    if [[ -r /proc/pressure/memory ]]; then
        cat /proc/pressure/memory
    else
        printf '%s\n' 'Unavailable: /proc/pressure/memory'
    fi

    echo
    echo "=== PSI IO ==="
    if [[ -r /proc/pressure/io ]]; then
        cat /proc/pressure/io
    else
        printf '%s\n' 'Unavailable: /proc/pressure/io'
    fi

    echo
    echo "=== VM SYSCTLS ==="
    sysctl vm.swappiness
    sysctl vm.dirty_ratio
    sysctl vm.dirty_background_ratio
} | tee "$OUT"
