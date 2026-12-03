#!/usr/bin/env bash

set -u
set -o pipefail
umask 077

PROJECT_DIR="${PROJECT_DIR:-$HOME/linux-log-security-tool}"

CONFIG_FILE="$PROJECT_DIR/config/analyzer.conf"
LOG_DIR="$PROJECT_DIR/logs"
ALERT_DIR="$PROJECT_DIR/alerts"
REPORT_DIR="$PROJECT_DIR/reports"

ANALYZER_LOG="$LOG_DIR/analyzer.log"
ALERT_LOG="$ALERT_DIR/security-alerts.log"

mkdir -p "$LOG_DIR" "$ALERT_DIR" "$REPORT_DIR"

if [[ ! -r "$CONFIG_FILE" ]]; then
    echo "ERROR: Cannot read configuration file: $CONFIG_FILE" >&2
    exit 2
fi

# shellcheck disable=SC1090
if ! bash -n "$CONFIG_FILE" || ! source "$CONFIG_FILE"; then
    echo "ERROR: Invalid configuration file: $CONFIG_FILE" >&2
    exit 2
fi

TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
REPORT_TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
HOSTNAME_SHORT="$(hostname -s)"

REPORT_FILE="$REPORT_DIR/security-report_${HOSTNAME_SHORT}_${REPORT_TIMESTAMP}_$$.txt"

OVERALL_STATE="INFO"
WARNING_COUNT=0
CRITICAL_COUNT=0
UNKNOWN_COUNT=0

log_message() {
    local level="$1"
    local category="$2"
    local message="$3"

    printf '%s | %s | %s | %s | %s\n' \
        "$TIMESTAMP" \
        "$HOSTNAME_SHORT" \
        "$level" \
        "$category" \
        "$message" |
        tee -a "$ANALYZER_LOG" >> "$REPORT_FILE"
}

alert_message() {
    local level="$1"
    local category="$2"
    local message="$3"

    printf '%s | %s | %s | %s | %s\n' \
        "$TIMESTAMP" \
        "$HOSTNAME_SHORT" \
        "$level" \
        "$category" \
        "$message" >> "$ALERT_LOG"
}

update_state() {
    local level="$1"

    case "$level" in
        WARNING)
            WARNING_COUNT=$((WARNING_COUNT + 1))

            if [[ "$OVERALL_STATE" == "INFO" ]]; then
                OVERALL_STATE="WARNING"
            fi
            ;;

        CRITICAL)
            CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
            OVERALL_STATE="CRITICAL"
            ;;

        UNKNOWN)
            UNKNOWN_COUNT=$((UNKNOWN_COUNT + 1))

            if [[ "$OVERALL_STATE" == "INFO" ]]; then
                OVERALL_STATE="UNKNOWN"
            fi
            ;;
    esac
}

evaluate_count() {
    local category="$1"
    local count="$2"
    local warning="$3"
    local critical="$4"

    if ! [[ "$count" =~ ^[0-9]+$ ]]; then
        log_message \
            "UNKNOWN" \
            "$category" \
            "Unable to parse event count"

        alert_message \
            "UNKNOWN" \
            "$category" \
            "Unable to parse event count"

        update_state "UNKNOWN"
        return
    fi

    if (( count >= critical )); then
        log_message \
            "CRITICAL" \
            "$category" \
            "count=$count threshold=$critical"

        alert_message \
            "CRITICAL" \
            "$category" \
            "count=$count threshold=$critical"

        update_state "CRITICAL"

    elif (( count >= warning )); then
        log_message \
            "WARNING" \
            "$category" \
            "count=$count threshold=$warning"

        alert_message \
            "WARNING" \
            "$category" \
            "count=$count threshold=$warning"

        update_state "WARNING"

    else
        log_message \
            "INFO" \
            "$category" \
            "count=$count"
    fi
}

collect_ssh_logs() {
    sudo journalctl --quiet \
        -u ssh \
        --since "$LOOKBACK_MINUTES minutes ago" \
        --no-pager 2>/dev/null
}

check_ssh_failures() {
    local logs count

    logs="$(collect_ssh_logs)" || {
        log_message \
            "UNKNOWN" \
            "SSH_FAILURES" \
            "Unable to read SSH journal"

        update_state "UNKNOWN"
        return
    }

    count="$(
        printf '%s\n' "$logs" |
        grep -Ec 'Failed password|authentication failure' || true
    )"

    evaluate_count \
        "SSH_FAILURES" \
        "$count" \
        "$SSH_FAILURE_WARNING" \
        "$SSH_FAILURE_CRITICAL"
}

check_invalid_users() {
    local logs count

    logs="$(collect_ssh_logs)" || {
        log_message \
            "UNKNOWN" \
            "INVALID_USERS" \
            "Unable to read SSH journal"

        update_state "UNKNOWN"
        return
    }

    count="$(
        printf '%s\n' "$logs" |
        grep -c 'Invalid user' || true
    )"

    evaluate_count \
        "INVALID_USERS" \
        "$count" \
        "$INVALID_USER_WARNING" \
        "$INVALID_USER_CRITICAL"
}

analyze_failed_sources() {
    local logs source_table top_count

    logs="$(collect_ssh_logs)" || {
        log_message \
            "UNKNOWN" \
            "SSH_SOURCE_ANALYSIS" \
            "Unable to read SSH journal"

        update_state "UNKNOWN"
        return
    }

    source_table="$(
        printf '%s\n' "$logs" |
        grep -E 'Failed password|Invalid user' |
        awk '{
            for (i=1; i<=NF; i++) {
                if ($i == "from") {
                    print $(i+1)
                    break
                }
            }
        }' |
        sort |
        uniq -c |
        sort -nr || true
    )"

    {
        echo
        echo "Top Sources Associated With Matching SSH Failures"
        echo "------------------------------------------------"
        if [[ -n "$source_table" ]]; then
            printf '%s\n' "$source_table" |
                head -n "$TOP_RESULTS"
        else
            echo "No matching source addresses found."
        fi
        echo
    } >> "$REPORT_FILE"

    top_count="$(
        printf '%s\n' "$source_table" |
        awk 'NR==1 {print $1}'
    )"

    if [[ -z "$top_count" ]]; then
        top_count=0
    fi

    evaluate_count \
        "TOP_SSH_FAILURE_SOURCE" \
        "$top_count" \
        "$SOURCE_FAILURE_WARNING" \
        "$SOURCE_FAILURE_CRITICAL"
}

report_successful_ssh() {
    local logs count

    logs="$(collect_ssh_logs)" || {
        log_message \
            "UNKNOWN" \
            "SUCCESSFUL_SSH" \
            "Unable to read SSH journal"

        update_state "UNKNOWN"
        return
    }

    count="$(
        printf '%s\n' "$logs" |
        grep -Ec 'Accepted (password|publickey)' || true
    )"

    log_message \
        "INFO" \
        "SUCCESSFUL_SSH" \
        "count=$count"

    {
        echo
        echo "Recent Successful SSH Authentication"
        echo "------------------------------------"

        printf '%s\n' "$logs" |
            grep -E 'Accepted (password|publickey)' |
            tail -n "$TOP_RESULTS" || true

        echo
    } >> "$REPORT_FILE"
}

check_sudo_failures() {
    local logs count

    if ! logs="$(sudo journalctl --quiet _COMM=sudo \
        --since "$LOOKBACK_MINUTES minutes ago" --no-pager)"; then
        log_message "UNKNOWN" "SUDO_FAILURES" "Unable to read sudo journal"
        update_state "UNKNOWN"
        return
    fi

    count="$(printf '%s\n' "$logs" |
        grep -Eic 'authentication failure|incorrect password' || true)"

    evaluate_count \
        "SUDO_FAILURES" \
        "$count" \
        "$SUDO_FAILURE_WARNING" \
        "$SUDO_FAILURE_CRITICAL"
}

report_sudo_commands() {
    {
        echo
        echo "Recent sudo Command Activity"
        echo "----------------------------"

        sudo journalctl \
            _COMM=sudo \
            --since "$LOOKBACK_MINUTES minutes ago" \
            --no-pager 2>/dev/null |
        grep 'COMMAND=' |
        tail -n "$TOP_RESULTS" || true

        echo
    } >> "$REPORT_FILE"
}

check_system_errors() {
    local logs count

    if ! logs="$(sudo journalctl --quiet -p err \
        --since "$LOOKBACK_MINUTES minutes ago" --no-pager -o cat)"; then
        log_message "UNKNOWN" "SYSTEM_ERRORS" "Unable to read system error journal"
        update_state "UNKNOWN"
        return
    fi

    count="$(printf '%s\n' "$logs" | awk 'NF {count++} END {print count+0}')"

    evaluate_count \
        "SYSTEM_ERRORS" \
        "$count" \
        "$SYSTEM_ERROR_WARNING" \
        "$SYSTEM_ERROR_CRITICAL"
}

report_recurring_errors() {
    {
        echo
        echo "Most Frequent Error Messages"
        echo "----------------------------"

        sudo journalctl \
            -p err \
            --since "$LOOKBACK_MINUTES minutes ago" \
            -o cat \
            --no-pager 2>/dev/null |
        awk 'NF' |
        sort |
        uniq -c |
        sort -nr |
        head -n "$TOP_RESULTS"

        echo
    } >> "$REPORT_FILE"
}

check_failed_units() {
    local units count

    if ! units="$(systemctl --failed --no-legend --plain)"; then
        log_message "UNKNOWN" "FAILED_SYSTEMD_UNITS" "Unable to query systemd"
        update_state "UNKNOWN"
        return
    fi

    count="$(printf '%s\n' "$units" | awk 'NF {count++} END {print count+0}')"

    evaluate_count \
        "FAILED_SYSTEMD_UNITS" \
        "$count" \
        "$FAILED_UNIT_WARNING" \
        "$FAILED_UNIT_CRITICAL"

    {
        echo
        echo "Failed systemd Units"
        echo "--------------------"

        systemctl --failed --no-pager || true

        echo
    } >> "$REPORT_FILE"
}

report_kernel_errors() {
    {
        echo
        echo "Recent Kernel Errors"
        echo "--------------------"

        sudo journalctl \
            -k \
            -p err \
            --since "$LOOKBACK_MINUTES minutes ago" \
            --no-pager 2>/dev/null |
        tail -n "$TOP_RESULTS"

        echo
    } >> "$REPORT_FILE"
}

write_report_header() {
    {
        echo "============================================================"
        echo " VERIQTA LINUX LOG ANALYSIS & SECURITY REPORT"
        echo "============================================================"
        echo
        echo "Host:             $HOSTNAME_SHORT"
        echo "Generated:        $TIMESTAMP"
        echo "Lookback window:  $LOOKBACK_MINUTES minutes"
        echo
    } > "$REPORT_FILE"
}

write_summary() {
    {
        echo
        echo "============================================================"
        echo " ANALYSIS SUMMARY"
        echo "============================================================"
        echo
        echo "Overall state:     $OVERALL_STATE"
        echo "Warnings:          $WARNING_COUNT"
        echo "Critical findings: $CRITICAL_COUNT"
        echo "Unknown checks:    $UNKNOWN_COUNT"
        echo
        echo "Important:"
        echo "A threshold finding identifies activity requiring review."
        echo "It does not by itself prove malicious activity or compromise."
        echo
    } >> "$REPORT_FILE"

    log_message \
        "INFO" \
        "SUMMARY" \
        "state=$OVERALL_STATE warnings=$WARNING_COUNT critical=$CRITICAL_COUNT unknown=$UNKNOWN_COUNT"
}

main() {
    write_report_header

    log_message \
        "INFO" \
        "ANALYZER" \
        "Starting log analysis"

    check_ssh_failures
    check_invalid_users
    analyze_failed_sources
    report_successful_ssh
    check_sudo_failures
    report_sudo_commands
    check_system_errors
    report_recurring_errors
    check_failed_units
    report_kernel_errors

    write_summary

    echo
    echo "Report created:"
    echo "$REPORT_FILE"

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
