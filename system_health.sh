#!/bin/bash

# -----------------------------
# System Health Monitoring Script
# -----------------------------

# Thresholds
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

# Get CPU usage (overall)
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | \
            awk '{print 100 - $8}' | cut -d. -f1)

# Get Memory usage (percentage)
MEM_USAGE=$(free | awk '/Mem/ {printf("%d", $3/$2 * 100)}')

# Get Disk usage for root partition
DISK_USAGE=$(df / | awk 'END{print +$5}')

# Check CPU
if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: CPU usage is high: $CPU_USAGE%"
fi

# Check Memory
if [ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]; then
    echo "ALERT: Memory usage is high: $MEM_USAGE%"
fi

# Check Disk
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: Disk usage is high: $DISK_USAGE%"
fi

# Check a specific process (example: nginx)
PROCESS_NAME="nginx"
if ! pgrep -x "$PROCESS_NAME" > /dev/null; then
    echo "ALERT: $PROCESS_NAME is NOT running!"
fi
