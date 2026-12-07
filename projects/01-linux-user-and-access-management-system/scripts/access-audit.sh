#!/usr/bin/env bash
set -euo pipefail

users=(alice bob carol david erin)
team_groups=(developers operations auditors)
directories=(development operations audit)

printf 'Access audit | %s | %s\n' "$(hostname)" "$(date -Is)"
sudo -v

for user in "${users[@]}"; do
    id "$user"
    sudo passwd -S "$user"
done

for group in "${team_groups[@]}"; do
    getent group "$group"
done

for directory in "${directories[@]}"; do
    sudo stat -c '%a %U:%G %n' "/srv/veriqta/$directory"
done

for user in carol david; do
    sudo -l -U "$user"
done
