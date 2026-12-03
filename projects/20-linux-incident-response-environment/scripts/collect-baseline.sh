#!/usr/bin/env bash

set -Eeuo pipefail

OUT="/var/lib/veriqta-ir/baseline"

install -d -m 0700 "$OUT"

date -u \
  > "${OUT}/collection-time.txt"

hostnamectl \
  > "${OUT}/hostname.txt"

uname -a \
  > "${OUT}/kernel.txt"

ip -brief address \
  > "${OUT}/addresses.txt"

ip route \
  > "${OUT}/routes.txt"

ss -lntup \
  > "${OUT}/listeners.txt"

ps auxww \
  > "${OUT}/processes.txt"

systemctl list-units \
  --type=service \
  --state=running \
  --no-pager \
  > "${OUT}/running-services.txt"

systemctl list-unit-files \
  --type=service \
  --no-pager \
  > "${OUT}/service-unit-files.txt"

getent passwd \
  > "${OUT}/passwd.txt"

getent group \
  > "${OUT}/group.txt"

getent group sudo \
  > "${OUT}/sudo-group.txt"

find /etc/systemd/system \
  -maxdepth 3 \
  -type f \
  -printf '%p\n' \
  | sort \
  > "${OUT}/local-systemd-files.txt"

find /etc/cron.d /etc/cron.daily /etc/cron.hourly \
  -maxdepth 2 \
  -type f \
  -printf '%p\n' 2>/dev/null \
  | sort \
  > "${OUT}/cron-files.txt"

dpkg-query \
  -W \
  -f='${Package}\t${Version}\n' \
  | sort \
  > "${OUT}/packages.txt"

ufw status verbose \
  > "${OUT}/ufw.txt"

find /var/www/veriqta \
  -type f \
  -exec sha256sum {} \; \
  | sort \
  > "${OUT}/web-hashes.txt"

find /etc/nginx \
  -type f \
  -exec sha256sum {} \; \
  | sort \
  > "${OUT}/nginx-hashes.txt"
