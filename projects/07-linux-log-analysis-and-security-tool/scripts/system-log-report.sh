#!/usr/bin/env bash

set -u

LOOKBACK="${1:-60 minutes ago}"

echo "============================================================"
echo " VERIQTA LINUX SYSTEM LOG REPORT"
echo "============================================================"
echo

echo "Host:"
hostname
echo

echo "Generated:"
date
echo

echo "Analysis window:"
echo "Since: $LOOKBACK"
echo

echo "============================================================"
echo " FAILED SYSTEMD UNITS"
echo "============================================================"

systemctl --failed --no-pager

echo
echo "============================================================"
echo " RECENT SSH AUTHENTICATION FAILURES"
echo "============================================================"

sudo journalctl \
-u ssh \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
grep -E 'Failed password|authentication failure|Invalid user' |
tail -n 30 || true

echo
echo "============================================================"
echo " SUCCESSFUL SSH AUTHENTICATION"
echo "============================================================"

sudo journalctl \
-u ssh \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
grep -E 'Accepted (password|publickey)' |
tail -n 30 || true

echo
echo "============================================================"
echo " TOP SSH FAILURE SOURCES"
echo "============================================================"

sudo journalctl \
-u ssh \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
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
sort -nr |
head -n 10 || true

echo
echo "============================================================"
echo " RECENT SUDO COMMANDS"
echo "============================================================"

sudo journalctl \
_COMM=sudo \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
grep 'COMMAND=' |
tail -n 20 || true

echo
echo "============================================================"
echo " SYSTEM ERRORS"
echo "============================================================"

sudo journalctl \
-p err \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
tail -n 30

echo
echo "============================================================"
echo " RECURRING ERROR MESSAGES"
echo "============================================================"

sudo journalctl \
-p err \
--since "$LOOKBACK" \
-o cat \
--no-pager 2>/dev/null |
awk 'NF' |
sort |
uniq -c |
sort -nr |
head -n 20

echo
echo "============================================================"
echo " KERNEL ERRORS"
echo "============================================================"

sudo journalctl \
-k \
-p err \
--since "$LOOKBACK" \
--no-pager 2>/dev/null |
tail -n 20

echo
echo "============================================================"
echo " END OF REPORT"
echo "============================================================"
