#!/usr/bin/env bash

set -u

PROJECT_DIR="$HOME/linux-server-monitoring"
CONFIG_FILE="$PROJECT_DIR/config/monitor.conf"
LOG_DIR="$PROJECT_DIR/logs"
ALERT_DIR="$PROJECT_DIR/alerts"

MONITOR_LOG="$LOG_DIR/monitor.log"
ALERT_LOG="$ALERT_DIR/alerts.log"

mkdir -p "$LOG_DIR" "$ALERT_DIR"

if [[ ! -r "$CONFIG_FILE" ]]; then
    echo "ERROR: Cannot read configuration: $CONFIG_FILE" >&2
    exit 2
fi

# shellcheck disable=SC1090
if ! bash -n "$CONFIG_FILE" || ! source "$CONFIG_FILE"; then
    echo "ERROR: Invalid monitoring configuration: $CONFIG_FILE" >&2
    exit 2
fi

HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

OVERALL_STATE="OK"
WARNING_COUNT=0
CRITICAL_COUNT=0
UNKNOWN_COUNT=0

log_line() {
    local message="$1"
    printf '%s | %s | %s\n' \
        "$TIMESTAMP" "$HOSTNAME" "$message" |
        tee -a "$MONITOR_LOG"
}

alert() {
    local severity="$1"
    local metric="$2"
    local message="$3"

    printf '%s | %s | %s | %s | %s\n' \
        "$TIMESTAMP" \
        "$HOSTNAME" \
        "$severity" \
        "$metric" \
        "$message" >> "$ALERT_LOG"
}

set_state() {
    local state="$1"

    case "$state" in
        WARNING)
            WARNING_COUNT=$((WARNING_COUNT + 1))

            if [[ "$OVERALL_STATE" == "OK" ]]; then
                OVERALL_STATE="WARNING"
            fi
            ;;

        CRITICAL)
            CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
            OVERALL_STATE="CRITICAL"
            ;;

        UNKNOWN)
            UNKNOWN_COUNT=$((UNKNOWN_COUNT + 1))

            if [[ "$OVERALL_STATE" == "OK" ]]; then
                OVERALL_STATE="UNKNOWN"
            fi
            ;;
    esac
}

check_integer_metric() {
    local name="$1"
    local value="$2"
    local warning="$3"
    local critical="$4"
    local unit="$5"

    if ! [[ "$value" =~ ^[0-9]+$ ]]; then
        log_line "UNKNOWN | $name | Unable to parse value: $value"
        alert "UNKNOWN" "$name" "Unable to parse metric value"
        set_state "UNKNOWN"
        return
    fi

    if (( value >= critical )); then
        log_line "CRITICAL | $name | ${value}${unit} | threshold=${critical}${unit}"
        alert "CRITICAL" "$name" "${value}${unit} >= ${critical}${unit}"
        set_state "CRITICAL"

    elif (( value >= warning )); then
        log_line "WARNING | $name | ${value}${unit} | threshold=${warning}${unit}"
        alert "WARNING" "$name" "${value}${unit} >= ${warning}${unit}"
        set_state "WARNING"

    else
        log_line "OK | $name | ${value}${unit}"
    fi
}

get_cpu_usage() {
    local cpu user nice system idle iowait irq softirq steal guest guest_nice
    local idle1 total1 idle2 total2
    local total_delta idle_delta usage

    read -r cpu user nice system idle iowait irq softirq steal guest guest_nice \
        < /proc/stat

    idle1=$((idle + iowait))
    total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 1

    read -r cpu user nice system idle iowait irq softirq steal guest guest_nice \
        < /proc/stat

    idle2=$((idle + iowait))
    total2=$((user + nice + system + idle + iowait + irq + softirq + steal))

    total_delta=$((total2 - total1))
    idle_delta=$((idle2 - idle1))

    if (( total_delta <= 0 )); then
        echo "UNKNOWN"
        return
    fi

    usage=$(( (100 * (total_delta - idle_delta)) / total_delta ))

    echo "$usage"
}

check_cpu() {
    local usage

    usage=$(get_cpu_usage)

    check_integer_metric \
        "CPU_USAGE" \
        "$usage" \
        "$CPU_WARNING" \
        "$CPU_CRITICAL" \
        "%"
}

check_memory() {
    local usage

    usage=$(free | awk '
        /^Mem:/ {
            if ($2 > 0) {
                printf "%.0f", (($2-$7)/$2)*100
            }
        }
    ')

    check_integer_metric \
        "MEMORY_USAGE" \
        "$usage" \
        "$MEMORY_WARNING" \
        "$MEMORY_CRITICAL" \
        "%"
}

check_disk() {
    local filesystem mount usage

    while read -r filesystem mount usage; do

        usage="${usage%\%}"

        check_integer_metric \
            "DISK_${mount}" \
            "$usage" \
            "$DISK_WARNING" \
            "$DISK_CRITICAL" \
            "%"

    done < <(
        df -P -x tmpfs -x devtmpfs |
        awk 'NR>1 {print $1, $6, $5}'
    )
}

check_inodes() {
    local filesystem mount usage

    while read -r filesystem mount usage; do

        usage="${usage%\%}"

        if [[ "$usage" == "-" ]]; then
            log_line "INFO | INODE_${mount} | Inode reporting not supported"
            continue
        fi

        check_integer_metric \
            "INODE_${mount}" \
            "$usage" \
            "$INODE_WARNING" \
            "$INODE_CRITICAL" \
            "%"

    done < <(
        df -Pi -x tmpfs -x devtmpfs |
        awk 'NR>1 {print $1, $6, $5}'
    )
}

check_load() {
    local load1 cpu_count warning critical state

    load1=$(awk '{print $1}' /proc/loadavg)
    cpu_count=$(nproc)

    warning=$(awk \
        -v cpu="$cpu_count" \
        -v factor="$LOAD_WARNING_PER_CPU" \
        'BEGIN {printf "%.2f", cpu * factor}')

    critical=$(awk \
        -v cpu="$cpu_count" \
        -v factor="$LOAD_CRITICAL_PER_CPU" \
        'BEGIN {printf "%.2f", cpu * factor}')

    state=$(awk \
        -v load_value="$load1" \
        -v warning="$warning" \
        -v critical="$critical" '
        BEGIN {
            if (load_value >= critical)
                print "CRITICAL"
            else if (load_value >= warning)
                print "WARNING"
            else
                print "OK"
        }')

    case "$state" in
        CRITICAL)
            log_line "CRITICAL | LOAD_1M | $load1 | critical=$critical"
            alert "CRITICAL" "LOAD_1M" "$load1 >= $critical"
            set_state "CRITICAL"
            ;;

        WARNING)
            log_line "WARNING | LOAD_1M | $load1 | warning=$warning"
            alert "WARNING" "LOAD_1M" "$load1 >= $warning"
            set_state "WARNING"
            ;;

        OK)
            log_line "OK | LOAD_1M | $load1 | CPUs=$cpu_count"
            ;;

        *)
            log_line "UNKNOWN | LOAD_1M | Unable to classify load"
            alert "UNKNOWN" "LOAD_1M" "Unable to classify load"
            set_state "UNKNOWN"
            ;;
    esac
}

check_zombies() {
    local count

    count=$(ps -eo state= |
        awk '$1 ~ /^Z/ {count++} END {print count+0}')

    if ! [[ "$count" =~ ^[0-9]+$ ]]; then
        log_line "UNKNOWN | ZOMBIE_PROCESSES | Unable to determine count"
        set_state "UNKNOWN"
        return
    fi

    if (( count >= ZOMBIE_CRITICAL )); then
        log_line "CRITICAL | ZOMBIE_PROCESSES | $count"
        alert "CRITICAL" "ZOMBIE_PROCESSES" "Detected $count zombie processes"
        set_state "CRITICAL"

    elif (( count >= ZOMBIE_WARNING )); then
        log_line "WARNING | ZOMBIE_PROCESSES | $count"
        alert "WARNING" "ZOMBIE_PROCESSES" "Detected $count zombie processes"
        set_state "WARNING"

    else
        log_line "OK | ZOMBIE_PROCESSES | $count"
    fi
}

check_services() {
    local service

    for service in "${CRITICAL_SERVICES[@]}"; do

        if systemctl is-active --quiet "$service"; then
            log_line "OK | SERVICE_$service | active"

        else
            log_line "CRITICAL | SERVICE_$service | not active"
            alert "CRITICAL" "SERVICE_$service" "Required service is not active"
            set_state "CRITICAL"
        fi

    done
}

check_failed_units() {
    local count

    count=$(systemctl --failed --no-legend --plain 2>/dev/null |
        awk 'NF {count++} END {print count+0}')

    if ! [[ "$count" =~ ^[0-9]+$ ]]; then
        log_line "UNKNOWN | FAILED_SYSTEMD_UNITS | Unable to determine count"
        set_state "UNKNOWN"
        return
    fi

    if (( count > 0 )); then
        log_line "WARNING | FAILED_SYSTEMD_UNITS | $count"
        alert "WARNING" "FAILED_SYSTEMD_UNITS" "$count failed units detected"
        set_state "WARNING"

    else
        log_line "OK | FAILED_SYSTEMD_UNITS | 0"
    fi
}

show_top_processes() {
    log_line "INFO | TOP_CPU_PROCESSES"

    ps -eo pid,user,comm,%cpu,%mem \
        --sort=-%cpu |
        head -n 6 |
        tee -a "$MONITOR_LOG"

    log_line "INFO | TOP_MEMORY_PROCESSES"

    ps -eo pid,user,comm,%cpu,%mem \
        --sort=-%mem |
        head -n 6 |
        tee -a "$MONITOR_LOG"
}

show_uptime() {
    local uptime_value

    uptime_value=$(uptime -p)

    log_line "INFO | UPTIME | $uptime_value"
}

main() {
    log_line "INFO | MONITOR_START"

    check_cpu
    check_memory
    check_disk
    check_inodes
    check_load
    check_zombies
    check_services
    check_failed_units
    show_uptime
    show_top_processes

    log_line \
        "SUMMARY | state=$OVERALL_STATE warnings=$WARNING_COUNT critical=$CRITICAL_COUNT unknown=$UNKNOWN_COUNT"

    case "$OVERALL_STATE" in
        CRITICAL)
            exit 2
            ;;

        WARNING|UNKNOWN)
            exit 1
            ;;

        *)
            exit 0
            ;;
    esac
}

main
