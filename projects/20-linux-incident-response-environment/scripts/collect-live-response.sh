#!/usr/bin/env bash

set -Eeuo pipefail

CASE_ID="${1:-}"

if [[ -z "$CASE_ID" ]]; then
    echo "Usage: $0 CASE_ID" >&2
    exit 2
fi

if [[ ! "$CASE_ID" =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$ ]]; then
    echo "Invalid case ID." >&2
    exit 2
fi

TIMESTAMP="$(
    date -u '+%Y%m%dT%H%M%SZ'
)"

umask 077
CASE_DIR="/var/lib/veriqta-ir/evidence/$CASE_ID"
install -d -m 0700 "$CASE_DIR"
OUT="$(mktemp -d "$CASE_DIR/${TIMESTAMP}.XXXXXX")"

date -u \
  > "${OUT}/collection-time.txt"

hostnamectl \
  > "${OUT}/hostname.txt"

uname -a \
  > "${OUT}/kernel.txt"

who \
  > "${OUT}/who.txt"

w \
  > "${OUT}/w.txt"

last \
  -F \
  > "${OUT}/last.txt"

lastlog \
  > "${OUT}/lastlog.txt"

ps auxww \
  > "${OUT}/ps-auxww.txt"

ps -eo \
  pid,ppid,user,lstart,etime,%cpu,%mem,args \
  --sort=pid \
  > "${OUT}/process-tree-data.txt"

ss -lntup \
  > "${OUT}/listening-sockets.txt"

ss -tunap \
  > "${OUT}/network-connections.txt"

ip -brief address \
  > "${OUT}/addresses.txt"

ip route \
  > "${OUT}/routes.txt"

ip neigh \
  > "${OUT}/neighbors.txt"

systemctl list-units \
  --type=service \
  --all \
  --no-pager \
  > "${OUT}/services.txt"

systemctl list-unit-files \
  --type=service \
  --no-pager \
  > "${OUT}/service-unit-files.txt"

systemctl --failed \
  --no-pager \
  > "${OUT}/failed-units.txt" || true

getent passwd \
  > "${OUT}/passwd.txt"

getent group \
  > "${OUT}/group.txt"

getent group sudo \
  > "${OUT}/sudo-group.txt"

find /etc/systemd/system \
  -type f \
  -printf '%TY-%Tm-%TdT%TH:%TM:%TS %u %g %m %p\n' \
  2>/dev/null \
  | sort \
  > "${OUT}/systemd-files.txt"

find /etc/cron.d /etc/cron.daily /etc/cron.hourly \
  -type f \
  -printf '%TY-%Tm-%TdT%TH:%TM:%TS %u %g %m %p\n' \
  2>/dev/null \
  | sort \
  > "${OUT}/cron-files.txt"

find /var/www/veriqta \
  -type f \
  -exec sha256sum {} \; \
  2>/dev/null \
  | sort \
  > "${OUT}/web-hashes.txt"

journalctl \
  --since "-24 hours" \
  --no-pager \
  > "${OUT}/journal-24h.txt"

journalctl \
  -u ssh \
  --since "-24 hours" \
  --no-pager \
  > "${OUT}/ssh-journal-24h.txt" || true

journalctl \
  -u nginx \
  --since "-24 hours" \
  --no-pager \
  > "${OUT}/nginx-journal-24h.txt" || true

ausearch \
  --start today \
  > "${OUT}/audit-today.txt" || true

ufw status verbose \
  > "${OUT}/ufw.txt"

dpkg-query \
  -W \
  -f='${Package}\t${Version}\n' \
  | sort \
  > "${OUT}/packages.txt"

(
    cd "$OUT"

    find . \
      -type f \
      ! -name SHA256SUMS \
      -exec sha256sum {} \; \
      | sort \
      > SHA256SUMS
)

echo "$OUT"
