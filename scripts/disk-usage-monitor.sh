#!/usr/bin/env bash

set -euo pipefail

THRESHOLD=80

echo "================================="
echo "       DISK USAGE REPORT"
echo "================================="

df -hP | awk 'NR == 1 || $6 == "/"'

USAGE=$(df -P / | awk 'NR == 2 {gsub("%", "", $5); print $5}')

echo
echo "Root filesystem usage: ${USAGE}%"
echo "Alert threshold: ${THRESHOLD}%"

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: Disk usage is above threshold!"
else
    echo "STATUS: Disk usage is within safe limits."
fi

echo "================================="
