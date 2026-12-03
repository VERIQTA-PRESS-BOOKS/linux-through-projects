#!/usr/bin/env bash
set -euo pipefail

echo "Checking Prometheus configuration..."
promtool check config /etc/prometheus/prometheus.yml

echo
echo "Checking Prometheus rules..."
promtool check rules /etc/prometheus/rules/*.yml

echo
echo "Checking Alertmanager..."
amtool check-config /etc/prometheus/alertmanager.yml

echo
echo "Configuration validation completed."
