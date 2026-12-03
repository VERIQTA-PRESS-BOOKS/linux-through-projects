#!/usr/bin/env bash

set -Eeuo pipefail
umask 027

REMOTE_LOG_ROOT="/var/log/remote"
REPORT_DIR="/opt/veriqta-security-monitor/reports"
ALERT_DIR="/opt/veriqta-security-monitor/alerts"
THRESHOLD="${AUTH_FAILURE_THRESHOLD:-5}"

mkdir -p "$REPORT_DIR" "$ALERT_DIR"

timestamp="$(date '+%Y%m%d-%H%M%S')"
report="${REPORT_DIR}/auth-${timestamp}.txt"
alert="${ALERT_DIR}/auth-${timestamp}.alert"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

{
    echo "VERIQTA Authentication Security Report"
    echo "Generated: $(date --iso-8601=seconds)"
    echo "Threshold: $THRESHOLD"
    echo
} > "$report"

if [[ ! -d "$REMOTE_LOG_ROOT" ]]; then
    echo "Remote log directory does not exist: $REMOTE_LOG_ROOT" >> "$report"
    exit 1
fi

grep -RhsE \
    'Failed password|Invalid user|authentication failure' \
    "$REMOTE_LOG_ROOT" > "$tmp" || {
    grep_status=$?
    if (( grep_status != 1 )); then
        echo "Unable to read all remote logs" >> "$report"
        exit 1
    fi
}

failure_count="$(wc -l < "$tmp")"

{
    echo "Authentication failure records found: $failure_count"
    echo
    echo "Sample evidence:"
    head -n 20 "$tmp"
} >> "$report"

if (( failure_count >= THRESHOLD )); then
    {
        echo "VERIQTA SECURITY ALERT"
        echo "Generated: $(date --iso-8601=seconds)"
        echo "Type: Authentication Failure Threshold"
        echo "Observed records: $failure_count"
        echo "Configured threshold: $THRESHOLD"
        echo
        echo "This alert requires investigation."
        echo "It does not by itself prove malicious activity."
    } > "$alert"

    echo "ALERT: authentication threshold reached"
    exit 2
fi

echo "OK: authentication threshold not reached"
exit 0
