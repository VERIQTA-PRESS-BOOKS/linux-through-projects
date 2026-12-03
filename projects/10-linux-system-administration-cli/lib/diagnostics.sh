#!/usr/bin/env bash

run_diagnostics() {

    section "BASIC SYSTEM DIAGNOSTICS"

    diagnose_failed_units
    diagnose_storage
    diagnose_memory
    diagnose_processes
    diagnose_network
    diagnose_logs
}

diagnose_failed_units() {

    subsection "1. Failed systemd Units"

    if command_exists systemctl; then

        systemctl \
            --failed \
            --no-pager

    else

        warn "systemctl unavailable."

    fi
}

diagnose_storage() {

    subsection "2. Filesystem Capacity"

    df \
        -hT \
        -x tmpfs \
        -x devtmpfs

    echo

    subsection "2A. Inode Capacity"

    df \
        -i \
        -x tmpfs \
        -x devtmpfs
}

diagnose_memory() {

    subsection "3. Memory"

    free -h
}

diagnose_processes() {

    subsection "4. High CPU Processes"

    ps \
        -eo pid,user,%cpu,%mem,stat,comm \
        --sort=-%cpu \
    | head -n 11

    subsection "4A. High Memory Processes"

    ps \
        -eo pid,user,%mem,%cpu,stat,comm \
        --sort=-%mem \
    | head -n 11
}

diagnose_network() {

    subsection "5. Interfaces"

    ip -brief address

    subsection "5A. Routes"

    ip route

    subsection "5B. Listening Sockets"

    ss -lntu

    subsection "5C. DNS Test"

    if getent ahosts "${DNS_TEST_NAME:-example.com}" \
        >/dev/null 2>&1; then

        ok "DNS resolution succeeded"

    else

        warn "DNS resolution failed"

    fi
}

diagnose_logs() {

    subsection "6. Recent Error-Level Journal Messages"

    if command_exists journalctl; then

        journalctl \
            -b \
            -p err \
            -n 20 \
            --no-pager

    else

        warn "journalctl unavailable."

    fi
}
