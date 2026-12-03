#!/usr/bin/env bash

show_system_info() {

    section "SYSTEM INFORMATION"

    printf '%-22s %s\n' \
        "Hostname:" \
        "$(hostname)"

    if command_exists hostnamectl; then

        printf '%-22s %s\n' \
            "Static hostname:" \
            "$(hostnamectl --static 2>/dev/null || echo unknown)"

    fi

    if [[ -r /etc/os-release ]]; then

        # shellcheck disable=SC1091
        source /etc/os-release

        printf '%-22s %s\n' \
            "Operating system:" \
            "${PRETTY_NAME:-unknown}"

    fi

    printf '%-22s %s\n' \
        "Kernel:" \
        "$(uname -r)"

    printf '%-22s %s\n' \
        "Architecture:" \
        "$(uname -m)"

    printf '%-22s %s\n' \
        "Current user:" \
        "$(id -un)"

    printf '%-22s %s\n' \
        "Current UID:" \
        "$(id -u)"

    printf '%-22s %s\n' \
        "Shell:" \
        "${SHELL:-unknown}"

    printf '%-22s %s\n' \
        "Current time:" \
        "$(date --iso-8601=seconds)"

    if command_exists systemd-detect-virt; then

        local virtualization

        virtualization="$(
            systemd-detect-virt 2>/dev/null ||
            true
        )"

        if [[ -z "$virtualization" ]]; then
            virtualization="none detected"
        fi

        printf '%-22s %s\n' \
            "Virtualization:" \
            "$virtualization"
    fi
}

show_uptime() {

    section "UPTIME"

    uptime

    echo

    if [[ -r /proc/uptime ]]; then

        local uptime_seconds
        local days
        local hours
        local minutes

        uptime_seconds="$(
            awk '{print int($1)}' /proc/uptime
        )"

        days=$((uptime_seconds / 86400))
        hours=$(((uptime_seconds % 86400) / 3600))
        minutes=$(((uptime_seconds % 3600) / 60))

        printf 'Calculated uptime: %d days, %d hours, %d minutes\n' \
            "$days" \
            "$hours" \
            "$minutes"
    fi
}

show_cpu() {

    section "CPU INFORMATION"

    local cpu_model
    local logical_cpus
    local load1
    local load5
    local load15

    cpu_model="$(
        awk -F: \
        '/model name/ {
            gsub(/^[ \t]+/, "", $2)
            print $2
            exit
        }' \
        /proc/cpuinfo
    )"

    logical_cpus="$(
        getconf _NPROCESSORS_ONLN
    )"

    read -r load1 load5 load15 _ < /proc/loadavg

    printf '%-22s %s\n' \
        "CPU model:" \
        "${cpu_model:-unknown}"

    printf '%-22s %s\n' \
        "Logical CPUs:" \
        "$logical_cpus"

    printf '%-22s %s\n' \
        "1-minute load:" \
        "$load1"

    printf '%-22s %s\n' \
        "5-minute load:" \
        "$load5"

    printf '%-22s %s\n' \
        "15-minute load:" \
        "$load15"

    subsection "Top CPU-Consuming Processes"

    ps \
        -eo pid,user,%cpu,%mem,comm \
        --sort=-%cpu \
    | head -n 11
}

show_memory() {

    section "MEMORY INFORMATION"

    free -h

    echo

    local total_kb
    local available_kb
    local used_kb
    local used_percent

    total_kb="$(
        awk \
        '/MemTotal:/ {
            print $2
        }' \
        /proc/meminfo
    )"

    available_kb="$(
        awk \
        '/MemAvailable:/ {
            print $2
        }' \
        /proc/meminfo
    )"

    if [[ -n "$total_kb" ]] &&
       [[ -n "$available_kb" ]] &&
       (( total_kb > 0 )); then

        used_kb=$((total_kb - available_kb))

        used_percent=$(
            awk \
            -v used="$used_kb" \
            -v total="$total_kb" \
            'BEGIN {
                printf "%.1f", (used / total) * 100
            }'
        )

        printf '\nEstimated memory used: %s%%\n' \
            "$used_percent"
    fi

    subsection "Top Memory-Consuming Processes"

    ps \
        -eo pid,user,%mem,%cpu,comm \
        --sort=-%mem \
    | head -n 11
}

show_storage() {

    section "STORAGE INFORMATION"

    subsection "Filesystem Capacity"

    df \
        -hT \
        -x tmpfs \
        -x devtmpfs

    subsection "Inode Usage"

    df \
        -i \
        -x tmpfs \
        -x devtmpfs

    subsection "Block Devices"

    lsblk \
        -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

    subsection "Mounted Filesystems"

    findmnt \
        -o TARGET,SOURCE,FSTYPE,OPTIONS
}

show_processes() {

    local limit="${1:-10}"

    if ! is_integer "$limit"; then
        error "Process limit must be an integer."
        return 2
    fi

    if (( limit < 1 || limit > 100 )); then
        error "Process limit must be between 1 and 100."
        return 2
    fi

    section "PROCESS INFORMATION"

    printf '%-24s %s\n' \
        "Total processes:" \
        "$(ps -e --no-headers | wc -l)"

    printf '%-24s %s\n' \
        "Running processes:" \
        "$(ps -eo stat= | grep -c '^R' || true)"

    printf '%-24s %s\n' \
        "Zombie processes:" \
        "$(ps -eo stat= | grep -c '^Z' || true)"

    subsection "Top CPU Processes"

    ps \
        -eo pid,ppid,user,stat,%cpu,%mem,etime,comm \
        --sort=-%cpu \
    | head -n $((limit + 1))

    subsection "Top Memory Processes"

    ps \
        -eo pid,ppid,user,stat,%mem,%cpu,etime,comm \
        --sort=-%mem \
    | head -n $((limit + 1))
}

show_network() {

    section "NETWORK INFORMATION"

    subsection "Interfaces"

    ip -brief address

    subsection "Routes"

    ip route

    subsection "Default Route"

    local default_route

    default_route="$(
        ip route show default |
        head -n 1
    )"

    if [[ -n "$default_route" ]]; then
        printf '%s\n' "$default_route"
    else
        warn "No default route detected."
    fi

    subsection "Listening TCP/UDP Sockets"

    if (( EUID == 0 )); then
        ss -lntup
    else
        ss -lntu
        echo
        info "Run as root to request additional process details where available."
    fi

    subsection "DNS Resolver Configuration"

    if [[ -r /etc/resolv.conf ]]; then

        grep \
            -E '^(nameserver|search|domain)' \
            /etc/resolv.conf \
        || true

    else
        warn "/etc/resolv.conf is not readable."
    fi
}

show_services() {

    section "SERVICE INFORMATION"

    if ! command_exists systemctl; then
        error "systemctl is not available."
        return 1
    fi

    subsection "Failed Units"

    systemctl \
        --failed \
        --no-pager

    subsection "Running Services"

    systemctl \
        list-units \
        --type=service \
        --state=running \
        --no-pager
}

show_logs() {

    local lines="${1:-20}"

    if ! is_integer "$lines"; then
        error "Log line count must be an integer."
        return 2
    fi

    if (( lines < 1 || lines > 200 )); then
        error "Log line count must be between 1 and 200."
        return 2
    fi

    section "RECENT HIGH-PRIORITY LOGS"

    if ! command_exists journalctl; then
        error "journalctl is not available."
        return 1
    fi

    journalctl \
        -b \
        -p err \
        -n "$lines" \
        --no-pager
}
