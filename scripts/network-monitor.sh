#!/usr/bin/env bash

set -u

GATEWAY=$(ip route | awk '/default/ {print $3; exit}')
INTERFACE=$(ip route | awk '/default/ {print $5; exit}')

PASS=0
FAIL=0

check() {
    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        echo "[PASS] $description"
        ((PASS+=1))
    else
        echo "[FAIL] $description"
        ((FAIL+=1))
    fi
}

echo "===================================="
echo "       NETWORK MONITOR REPORT"
echo "===================================="

echo "Interface: ${INTERFACE:-Unknown}"
echo "Gateway: ${GATEWAY:-Unknown}"
echo

if [ -n "$GATEWAY" ]; then
    check "Gateway connectivity" ping -c 2 -W 2 "$GATEWAY"
else
    echo "[FAIL] Default gateway not found"
    ((FAIL+=1))
fi

check "Internet connectivity (8.8.8.8)" ping -c 2 -W 2 8.8.8.8
check "DNS resolution (google.com)" getent hosts google.com
check "Local HTTP server (localhost)" curl -fsSI --max-time 5 http://localhost

echo
echo "===================================="
echo "PASS: $PASS"
echo "FAIL: $FAIL"

if [ "$FAIL" -eq 0 ]; then
    echo "OVERALL STATUS: HEALTHY"
else
    echo "OVERALL STATUS: ATTENTION REQUIRED"
fi

echo "===================================="

[ "$FAIL" -eq 0 ]
