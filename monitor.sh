#!/bin/bash
# monitor.sh - log monitoring and system health check

REPORT="$HOME/monitor_report.txt"

echo "Monitor Report: $(date)" > "$REPORT"

# Log monitoring
grep -iE "failed|error" /var/log/syslog >> "$REPORT"

# Disk usage
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK" -gt 20 ]; then
    echo "WARNING: Disk usage is ${DISK}%" >> "$REPORT"
fi

# CPU usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int(100 - $8)}')
if [ "$CPU" -gt 70 ]; then
    echo "WARNING: CPU usage is ${CPU}%" >> "$REPORT"
fi
