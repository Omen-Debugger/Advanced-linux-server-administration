#!/bin/bash

echo "======================================"
echo "       PROCESS MONITORING REPORT"
echo "======================================"

echo ""
echo "SERVER UPTIME:"
uptime

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "TOP 5 CPU CONSUMING PROCESSES:"
ps aux --sort=-%cpu | head -6

echo ""
echo "TOP 5 MEMORY CONSUMING PROCESSES:"
ps aux --sort=-%mem | head -6

echo ""
echo "PROCESS COUNT:"
ps -e --no-headers | wc -l

echo ""
echo "Monitoring report completed."
