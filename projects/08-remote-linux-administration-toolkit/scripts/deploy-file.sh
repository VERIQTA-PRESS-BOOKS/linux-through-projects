#!/usr/bin/env bash

set -u
set -o pipefail

PROJECT_DIR="${PROJECT_DIR:-$HOME/remote-linux-admin-toolkit}"

HOSTS_FILE="$PROJECT_DIR/config/hosts.conf"

if (( $# != 2 )); then
    echo "Usage: $0 LOCAL_FILE REMOTE_DIRECTORY" >&2
    exit 2
fi

LOCAL_FILE="$1"
REMOTE_DIRECTORY="$2"

if [[ ! -f "$LOCAL_FILE" ]]; then
    echo "ERROR: Local file does not exist: $LOCAL_FILE" >&2
    exit 2
fi

if [[ ! -r "$HOSTS_FILE" ]]; then
    echo "ERROR: Cannot read inventory: $HOSTS_FILE" >&2
    exit 2
fi

status=0
while IFS='|' read -r host role; do

    [[ -z "$host" ]] && continue
    [[ "$host" == \#* ]] && continue

    echo
    echo "Deploying to $host..."

    if ! ssh -n \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        "$host" \
        'true' \
        >/dev/null 2>&1; then

        echo "[FAIL] Cannot connect to $host"
        status=1
        continue
    fi

    if scp \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        "$LOCAL_FILE" \
        "$host:$REMOTE_DIRECTORY/" </dev/null; then

        echo "[PASS] File copied to $host"

    else

        echo "[FAIL] File copy failed for $host"
        status=1
    fi

done < "$HOSTS_FILE"

exit "$status"
