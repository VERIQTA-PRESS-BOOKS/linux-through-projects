#!/usr/bin/env bash
set -euo pipefail

timestamp="$(date -u +%Y%m%dT%H%M%SZ)"
dir="evidence/$timestamp"

mkdir -p "$dir"

date -u > "$dir/time.txt"

curl -fsS \
  http://192.168.56.20:9090/api/v1/targets \
  > "$dir/prometheus-targets.json"

curl -fsS \
  'http://192.168.56.20:9090/api/v1/query?query=up' \
  > "$dir/up-query.json"

curl -fsS \
  'http://192.168.56.20:9090/api/v1/query?query=probe_success' \
  > "$dir/probe-success.json"

curl -fsS \
  http://192.168.56.20:9090/api/v1/alerts \
  > "$dir/alerts.json"

curl -fsS \
  http://192.168.56.20:3000/api/health \
  > "$dir/grafana-health.json"

./scripts/observability-health.sh \
  > "$dir/platform-health.txt" 2>&1 || true

echo "Evidence: $dir"
