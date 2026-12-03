#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(
    cd "$(dirname "${BASH_SOURCE[0]}")/.." \
    && pwd
)"

BUILD_DIR="${PROJECT_DIR}/build"
ARTIFACT_DIR="${PROJECT_DIR}/artifacts"

COMMIT_SHA="$(
    git -C "$PROJECT_DIR" rev-parse HEAD
)"

SHORT_SHA="$(
    git -C "$PROJECT_DIR" rev-parse --short=7 HEAD
)"

BUILD_TIME="$(
    date -u '+%Y-%m-%dT%H:%M:%SZ'
)"

RELEASE_ID="$(
    date -u '+%Y%m%d-%H%M%S'
)-${SHORT_SHA}"

rm -rf "$BUILD_DIR"

mkdir -p \
    "$BUILD_DIR" \
    "$ARTIFACT_DIR"

cp "${PROJECT_DIR}/application/app.py" "${PROJECT_DIR}/application/VERSION" "$BUILD_DIR/"

cat > "${BUILD_DIR}/BUILD-INFO" <<EOF
release_id=${RELEASE_ID}
commit_sha=${COMMIT_SHA}
build_time=${BUILD_TIME}
EOF

ARTIFACT="${ARTIFACT_DIR}/${RELEASE_ID}.tar.gz"

tar \
    -C "$BUILD_DIR" \
    -czf "$ARTIFACT" \
    .

(cd "$ARTIFACT_DIR" && sha256sum "$(basename "$ARTIFACT")") \
    > "${ARTIFACT}.sha256"

printf '%s\n' "$RELEASE_ID" \
    > "${ARTIFACT_DIR}/LATEST_RELEASE"

printf '%s\n' "$ARTIFACT"
