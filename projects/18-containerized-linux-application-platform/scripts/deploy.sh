#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(
    cd "$(dirname "${BASH_SOURCE[0]}")/.." \
    && pwd
)"

COMPOSE_FILE="${PROJECT_DIR}/compose.yaml"
ENV_FILE="${PROJECT_DIR}/config/.env"
APP_IMAGE="veriqta-portal-app:1.0.0"

log() {
    printf '[%s] %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$*"
}

fail() {
    log "ERROR: $*"
    exit 1
}

[[ -f "$COMPOSE_FILE" ]] \
    || fail "Compose file not found."

[[ -f "$ENV_FILE" ]] \
    || fail "Environment file not found."

command -v docker >/dev/null 2>&1 \
    || fail "Docker command not found."

docker info >/dev/null 2>&1 \
    || fail "Docker daemon unavailable."

log "Validating Compose configuration."

docker compose \
    --env-file "$ENV_FILE" \
    -f "$COMPOSE_FILE" \
    config \
    --quiet

log "Building application image."

docker compose \
    --env-file "$ENV_FILE" \
    -f "$COMPOSE_FILE" \
    build app

docker image inspect \
    "$APP_IMAGE" \
    >/dev/null

log "Starting platform."

docker compose \
    --env-file "$ENV_FILE" \
    -f "$COMPOSE_FILE" \
    up -d --wait --wait-timeout 180

log "Current service state."

docker compose \
    --env-file "$ENV_FILE" \
    -f "$COMPOSE_FILE" \
    ps

log "Deployment completed."
