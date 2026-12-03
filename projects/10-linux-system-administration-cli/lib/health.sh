#!/usr/bin/env bash

HEALTH_OK=0
HEALTH_WARN=0
HEALTH_CRIT=0

reset_health_counters() {
    HEALTH_OK=0
    HEALTH_WARN=0
    HEALTH_CRIT=0
}

health_ok() {
    ok "$1"
    HEALTH_OK=$((HEALTH_OK + 1))
}

health_warn() {
    warn "$1"
    HEALTH_WARN=$((HEALTH_WARN + 1))
}

health_crit() {
    critical "$1"
    HEALTH_CRIT=$((HEALTH_CRIT + 1))
}

check_memory_health() {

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

    if [[ -z "$total_kb" ]] ||
       [[ -z "$available_kb" ]] ||
       (( total_kb <= 0 )); then

        health_warn "Unable to calculate memory usage."
        return
    fi

    used_kb=$((total_kb - available_kb))

    used_percent=$(
        awk \
        -v used="$used_kb" \
        -v total="$total_kb" \
        'BEGIN {
            printf "%d", (used / total) * 100
        }'
    )

    if (( used_percent >= MEMORY_CRIT_PERCENT )); then

        health_crit \
        "Memory usage ${used_percent}% >= critical threshold ${MEMORY_CRIT_PERCENT}%"

    elif (( used_percent >= MEMORY_WARN_PERCENT )); then

        health_warn \
        "Memory usage ${used_percent}% >= warning threshold ${MEMORY_WARN_PERCENT}%"

    else

        health_ok \
        "Memory usage ${used_percent}%"

    fi
}

check_cpu_health() {

    local load1
    local cpus
    local load_percent

    read -r load1 _ < /proc/loadavg

    cpus="$(
        getconf _NPROCESSORS_ONLN
    )"

    if ! is_integer "$cpus" ||
       (( cpus < 1 )); then

        health_warn "Unable to determine online CPU count."
        return
    fi

    load_percent=$(
        awk \
        -v load="$load1" \
        -v cpus="$cpus" \
        'BEGIN {
            printf "%d", (load / cpus) * 100
        }'
    )

    if (( load_percent >= CPU_LOAD_CRIT_PERCENT )); then

        health_crit \
        "1-minute load equivalent ${load_percent}% of online CPU count"

    elif (( load_percent >= CPU_LOAD_WARN_PERCENT )); then

        health_warn \
        "1-minute load equivalent ${load_percent}% of online CPU count"

    else

        health_ok \
        "1-minute load equivalent ${load_percent}% of online CPU count"

    fi
}

check_disk_health() {

    while read -r filesystem blocks used available capacity mountpoint; do

        [[ "$filesystem" == "Filesystem" ]] &&
            continue

        local percent

        percent="${capacity%\%}"

        if ! is_integer "$percent"; then
            continue
        fi

        if (( percent >= DISK_CRIT_PERCENT )); then

            health_crit \
            "Filesystem $mountpoint usage ${percent}%"

        elif (( percent >= DISK_WARN_PERCENT )); then

            health_warn \
            "Filesystem $mountpoint usage ${percent}%"

        else

            health_ok \
            "Filesystem $mountpoint usage ${percent}%"

        fi

    done < <(
        df \
            -P \
            -x tmpfs \
            -x devtmpfs
    )
}

check_inode_health() {

    while read -r filesystem inodes iused ifree iuse mountpoint; do

        [[ "$filesystem" == "Filesystem" ]] &&
            continue

        local percent

        percent="${iuse%\%}"

        if ! is_integer "$percent"; then
            continue
        fi

        if (( percent >= INODE_CRIT_PERCENT )); then

            health_crit \
            "Filesystem $mountpoint inode usage ${percent}%"

        elif (( percent >= INODE_WARN_PERCENT )); then

            health_warn \
            "Filesystem $mountpoint inode usage ${percent}%"

        else

            health_ok \
            "Filesystem $mountpoint inode usage ${percent}%"

        fi

    done < <(
        df \
            -Pi \
            -x tmpfs \
            -x devtmpfs
    )
}

check_failed_units() {

    if ! command_exists systemctl; then
        health_warn "systemctl unavailable."
        return
    fi

    local failed_count

    failed_count="$(
        systemctl \
            --failed \
            --no-legend \
            --plain \
        | awk 'NF {count++} END {print count+0}'
    )"

    if (( failed_count > 0 )); then

        health_warn \
        "$failed_count failed systemd unit(s) detected"

    else

        health_ok \
        "No failed systemd units detected"

    fi
}

check_default_route() {

    if ip route show default |
       grep -q '^default'; then

        health_ok "Default route detected"

    else

        health_warn "No default route detected"

    fi
}

check_dns() {

    if [[ "$CHECK_DNS" != "true" ]]; then
        return
    fi

    if getent ahosts "$DNS_TEST_NAME" \
        >/dev/null 2>&1; then

        health_ok \
        "DNS resolution successful for $DNS_TEST_NAME"

    else

        health_warn \
        "DNS resolution failed for $DNS_TEST_NAME"

    fi
}

check_gateway() {

    if [[ "$CHECK_GATEWAY" != "true" ]]; then
        return
    fi

    local gateway

    gateway="$(
        ip route show default |
        awk '
            /^default/ {
                for (i = 1; i <= NF; i++) {
                    if ($i == "via") {
                        print $(i + 1)
                        exit
                    }
                }
            }
        '
    )"

    if [[ -z "$gateway" ]]; then

        health_warn \
        "Gateway address could not be determined"

        return
    fi

    if command_exists ping; then

        if ping \
            -c 1 \
            -W 2 \
            "$gateway" \
            >/dev/null 2>&1; then

            health_ok \
            "Default gateway $gateway responded to ICMP"

        else

            health_warn \
            "Default gateway $gateway did not respond to ICMP"

        fi

    else

        health_warn \
        "ping unavailable; gateway reachability not tested"

    fi
}

show_health() {

    reset_health_counters

    section "SYSTEM HEALTH"

    check_cpu_health
    check_memory_health
    check_disk_health
    check_inode_health
    check_failed_units
    check_default_route
    check_dns
    check_gateway

    subsection "Health Summary"

    printf '%-12s %d\n' "OK:" "$HEALTH_OK"
    printf '%-12s %d\n' "Warnings:" "$HEALTH_WARN"
    printf '%-12s %d\n' "Critical:" "$HEALTH_CRIT"

    if (( HEALTH_CRIT > 0 )); then
        return 2
    fi

    if (( HEALTH_WARN > 0 )); then
        return 1
    fi

    return 0
}
