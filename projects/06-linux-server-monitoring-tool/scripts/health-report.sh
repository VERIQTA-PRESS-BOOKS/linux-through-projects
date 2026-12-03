#!/usr/bin/env bash

echo "=================================================="
echo " VERIQTA LINUX SERVER HEALTH REPORT"
echo "=================================================="
echo

echo "Generated:"
date
echo

echo "Hostname:"
hostname
echo

echo "Operating System:"
grep PRETTY_NAME /etc/os-release
echo

echo "Kernel:"
uname -r
echo

echo "Uptime:"
uptime -p
echo

echo "Load Average:"
cat /proc/loadavg
echo

echo "CPU Count:"
nproc
echo

echo "Memory:"
free -h
echo

echo "Filesystems:"
df -hT -x tmpfs -x devtmpfs
echo

echo "Inodes:"
df -i -x tmpfs -x devtmpfs
echo

echo "Top CPU Processes:"
ps -eo pid,user,comm,%cpu,%mem \
--sort=-%cpu | head -n 11
echo

echo "Top Memory Processes:"
ps -eo pid,user,comm,%cpu,%mem \
--sort=-%mem | head -n 11
echo

echo "Failed systemd Units:"
systemctl --failed --no-pager
echo

echo "Recent High-Priority Journal Messages:"
journalctl -p err -n 20 --no-pager 2>/dev/null
echo

echo "=================================================="
echo " END OF REPORT"
echo "=================================================="
