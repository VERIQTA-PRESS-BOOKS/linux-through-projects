#!/usr/bin/env bash
set -euo pipefail

user=labtemp01
group=developers
home=/home/labtemp01

sudo -v
getent group "$group" >/dev/null || {
    echo "Missing team group: $group" >&2
    exit 1
}
if getent passwd "$user" >/dev/null ||
   getent group "$user" >/dev/null ||
   sudo test -e "$home" ||
   sudo test -L "$home"; then
    echo "Account, group, or home already exists: $user" >&2
    exit 1
fi
sudo useradd -m -U -d "$home" -s /bin/bash -G "$group" "$user"
id "$user"
