#!/usr/bin/env bash
set -euo pipefail

LABEL="${1:-capture}"
DURATION="${2:-30}"
OUT="evidence/${LABEL}-$(date +%Y%m%d-%H%M%S)"

mkdir -p "$OUT"

echo "Capturing ${DURATION}s performance evidence in ${OUT}"

uptime > "${OUT}/uptime.txt"
free -h > "${OUT}/free.txt"
if [[ -r /proc/pressure/cpu ]]; then
    cat /proc/pressure/cpu > "${OUT}/psi-cpu-start.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/cpu' > "${OUT}/psi-cpu-start.txt"
fi
if [[ -r /proc/pressure/memory ]]; then
    cat /proc/pressure/memory > "${OUT}/psi-memory-start.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/memory' > "${OUT}/psi-memory-start.txt"
fi
if [[ -r /proc/pressure/io ]]; then
    cat /proc/pressure/io > "${OUT}/psi-io-start.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/io' > "${OUT}/psi-io-start.txt"
fi

vmstat 1 "$DURATION" > "${OUT}/vmstat.txt" &
P1=$!

mpstat -P ALL 1 "$DURATION" > "${OUT}/mpstat.txt" &
P2=$!

pidstat -u -r -d -w 1 "$DURATION" > "${OUT}/pidstat.txt" &
P3=$!

iostat -xz 1 "$DURATION" > "${OUT}/iostat.txt" &
P4=$!

sar -n DEV 1 "$DURATION" > "${OUT}/sar-network.txt" &
P5=$!

failed=0
for pid in "$P1" "$P2" "$P3" "$P4" "$P5"; do
    if ! wait "$pid"; then
        printf 'Collector process %s failed. Review its output in %s.\n' "$pid" "$OUT" >&2
        failed=1
    fi
done

if [[ -r /proc/pressure/cpu ]]; then
    cat /proc/pressure/cpu > "${OUT}/psi-cpu-end.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/cpu' > "${OUT}/psi-cpu-end.txt"
fi
if [[ -r /proc/pressure/memory ]]; then
    cat /proc/pressure/memory > "${OUT}/psi-memory-end.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/memory' > "${OUT}/psi-memory-end.txt"
fi
if [[ -r /proc/pressure/io ]]; then
    cat /proc/pressure/io > "${OUT}/psi-io-end.txt"
else
    printf '%s\n' 'Unavailable: /proc/pressure/io' > "${OUT}/psi-io-end.txt"
fi

echo "$OUT"
exit "$failed"
