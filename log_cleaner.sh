#!/usr/bin/env bash
set -euo pipefail

# Ensure the script is run with root privileges
if [ "$EUID" -ne 0 ]; then
    echo "CRITICAL: This script must be run as root to access system logs." >&2
    exit 1
fi

echo "=== STEP 1: Vacuuming Systemd Journal Logs ==="
# Systemd journal files are binary; you cannot use standard text truncation on them.
# This rotates the current active journal files and truncates the history down to zero.
echo "Rotating and vacuuming journal logs..."
journalctl --rotate
journalctl --vacuum-time=1s

echo -e "\n=== STEP 2: Truncating Standard Text Logs ==="
# Find all active text-based log files in the standard log directory
# and truncate them to 0 bytes using true shell truncation (: > or >).
# This preserves the file permissions and ownership so daemons don't crash.

if [ -d "/var/log" ]; then
    echo "Locating and emptying text-based log files..."
    find /var/log -type f -name "*.log" -o -name "messages" -o -name "secure" -o -name "auth.log" | while read -r log_file; do
        echo "Clearing: $log_file"
        # Using true truncation (cat /dev/null > file) preserves the open file descriptors 
        # of running processes so you don't have to restart services.
        cat /dev/null > "$log_file"
    done
else
    echo "/var/log directory not found or custom configured."
fi

echo -e "\n=== STEP 3: Flushing Kernel Ring Buffer ==="
# Clear the dmesg ring buffer (kernel logs)
dmesg -c > /dev/null

echo -e "\nSUCCESS: Log entries cleared. System logging services remain fully intact."