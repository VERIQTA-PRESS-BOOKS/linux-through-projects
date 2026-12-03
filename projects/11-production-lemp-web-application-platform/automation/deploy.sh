#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(
    cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." &&
    pwd
)"

APP_SOURCE="$PROJECT_DIR/application"
APP_TARGET="/srv/veriqta-portal"

NGINX_SOURCE="$PROJECT_DIR/config/nginx/portal.veriqta.test.conf"
NGINX_TARGET="/etc/nginx/sites-available/portal.veriqta.test"
NGINX_ENABLED="/etc/nginx/sites-enabled/portal.veriqta.test"

log() {
    printf '[INFO] %s\n' "$1"
}

fail() {
    printf '[ERROR] %s\n' "$1" >&2
    exit 1
}

if (( EUID != 0 )); then
    fail "Run this deployment with sudo."
fi

for command in install php nginx systemctl; do
    if ! command -v "$command" >/dev/null 2>&1; then
        fail "Required command is missing: $command"
    fi
done

for file in \
    "$APP_SOURCE/public/index.php" \
    "$APP_SOURCE/public/health.php" \
    "$APP_SOURCE/src/database.php" \
    "$NGINX_SOURCE"
do
    [[ -f "$file" ]] ||
        fail "Required file is missing: $file"
done

log "Validating PHP source"

php -l "$APP_SOURCE/public/index.php" >/dev/null
php -l "$APP_SOURCE/public/health.php" >/dev/null
php -l "$APP_SOURCE/src/database.php" >/dev/null

log "Creating application directories"

install \
    -d \
    -o root \
    -g root \
    -m 0755 \
    "$APP_TARGET"

install \
    -d \
    -o root \
    -g www-data \
    -m 0750 \
    "$APP_TARGET/public"

install \
    -d \
    -o root \
    -g www-data \
    -m 0750 \
    "$APP_TARGET/src"

log "Deploying PHP source"

install \
    -o root \
    -g www-data \
    -m 0640 \
    "$APP_SOURCE/public/index.php" \
    "$APP_TARGET/public/index.php"

install \
    -o root \
    -g www-data \
    -m 0640 \
    "$APP_SOURCE/public/health.php" \
    "$APP_TARGET/public/health.php"

install \
    -o root \
    -g www-data \
    -m 0640 \
    "$APP_SOURCE/src/database.php" \
    "$APP_TARGET/src/database.php"

log "Deploying Nginx configuration"

install \
    -o root \
    -g root \
    -m 0644 \
    "$NGINX_SOURCE" \
    "$NGINX_TARGET"

if [[ ! -L "$NGINX_ENABLED" ]]; then
    ln -s \
        "$NGINX_TARGET" \
        "$NGINX_ENABLED"
fi

log "Validating Nginx"

nginx -t

log "Reloading Nginx"

systemctl reload nginx

log "Deployment completed successfully"
