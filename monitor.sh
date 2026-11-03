#!/bin/bash
# monitor.sh - log monitoring and system health check

REPORT="./monitor_report.txt"

echo "Monitor Report: $(date)" > "$REPORT"

# Log monitoring
log_check() {
    for keyword in failed error; do
        grep -i "$keyword" /var/log/syslog >> "$REPORT"
    done
}
log_check

# Disk usage
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK" -gt 20 ]; then
    echo "WARNING: Disk usage is ${DISK}%" >> "$REPORT"
fi

# CPU usage
CPU=$(top -bn1 | grep "Cpu(s)" | sed "s/,/ /g" | awk '{for(i=1;i<=NF;i++) if($i=="id") print int(100-$(i-1))}')
CPU=${CPU:-0}
if [ "$CPU" -gt 70 ]; then
    echo "WARNING: CPU usage is ${CPU}%" >> "$REPORT"
fi
