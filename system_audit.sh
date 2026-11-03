#!/bin/bash
# system_audit.sh - System Security Audit

REPORT="$HOME/security_report.txt"
echo "Security Audit: $(date)" > "$REPORT"

# Check logged in users
echo "Logged-in Users:" >> "$REPORT"
who >> "$REPORT"

# Check recent login history
echo "Recent Logins:" >> "$REPORT"
last -n 10 >> "$REPORT"

# Check listening ports
echo "Listening Ports:" >> "$REPORT"
if command -v ss > /dev/null 2>&1; then
    ss -tuln >> "$REPORT"
else
    echo "ss command not found" >> "$REPORT"
fi
