#!/usr/bin/env bash
set -u

OBS_HOST=${OBS_HOST:-192.168.56.20}
failures=0

check_http() {
    name="$1"
    url="$2"

    if curl -fsS --max-time 5 "$url" >/dev/null; then
        printf '[PASS] %s\n' "$name"
    else
        printf '[FAIL] %s\n' "$name"
        failures=$((failures + 1))
    fi
}

check_http "Prometheus" \
  "http://${OBS_HOST}:9090/-/ready"

check_http "Alertmanager" \
  "http://${OBS_HOST}:9093/-/ready"

check_http "Grafana" \
  "http://${OBS_HOST}:3000/api/health"

check_http "Loki" \
  "http://${OBS_HOST}:3100/ready"

if scrape_result=$(curl -fsS --max-time 5 --get \
    --data-urlencode 'query=up{job="linux"}' \
    "http://${OBS_HOST}:9090/api/v1/query") &&
    jq -e '.status == "success" and
      (.data.result | map(select(.value[1] == "1") | .metric.hostname) | sort) ==
      ["admin01","db01","obs01","web01","web02"]' <<<"$scrape_result" >/dev/null; then
    printf '[PASS] Prometheus scrapes all five Linux hosts\n'
else
    printf '[FAIL] Prometheus did not confirm all five Linux hosts\n'
    failures=$((failures + 1))
fi

printf '\nFailures: %d\n' "$failures"

exit "$failures"
