#!/usr/bin/env bash
set -euo pipefail
sudo -v

check() {
    local user=$1 flag=$2 file=$3 expected=$4 result
    if result=$(sudo -u "$user" -- /bin/bash -c '
        if [ "$1" = -r ]; then
            if test -r "$2"; then echo allowed; else echo denied; fi
        else
            if test -w "$2"; then echo allowed; else echo denied; fi
        fi
    ' bash "$flag" "$file"); then
        if [[ "$result" == "$expected" ]]; then
            printf 'PASS %s %s %s %s\n' "$user" "$flag" "$file" "$result"
            return 0
        fi
    fi
    printf 'FAIL %s %s %s\n' "$user" "$flag" "$file" >&2
    return 1
}

dev=/srv/veriqta/development/dev-data.txt
ops=/srv/veriqta/operations/ops-data.txt
audit=/srv/veriqta/audit/audit-data.txt

for file in "$dev" "$ops" "$audit"; do
    sudo test -f "$file" || { echo "Missing test file: $file" >&2; exit 1; }
done
for user in alice bob carol david erin; do
    id "$user" >/dev/null || exit 1
done

check alice -r "$dev" allowed
check bob   -w "$dev" allowed
check carol -r "$ops" allowed
check david -w "$ops" allowed
check erin  -r "$audit" allowed
check erin  -w "$audit" denied
check erin  -r "$dev" denied
check alice -r "$ops" denied
check carol -r "$dev" denied
check bob   -r "$audit" denied
