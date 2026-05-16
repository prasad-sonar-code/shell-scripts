#!/bin/bash
# Disk Space Alert Script
# Sends alert when disk usage exceeds threshold

THRESHOLD=80
EMAIL="prasadsonar030@gmail.com"
HOSTNAME=$(hostname)

echo "============================================"
echo "   DISK SPACE MONITOR - $(date)"
echo "============================================"

df -h | grep -vE '^Filesystem|tmpfs|cdrom' | while read line; do
    usage=$(echo $line | awk '{print $5}' | sed 's/%//')
    partition=$(echo $line | awk '{print $6}')
    total=$(echo $line | awk '{print $2}')
    used=$(echo $line | awk '{print $3}')
    available=$(echo $line | awk '{print $4}')

    echo "Partition: $partition"
    echo "  Total:     $total"
    echo "  Used:      $used"
    echo "  Available: $available"
    echo "  Usage:     $usage%"

    if [ $usage -ge $THRESHOLD ]; then
        echo "  ⚠️  ALERT: Disk usage above ${THRESHOLD}% on $partition!"
    else
        echo "  ✅ OK"
    fi
    echo ""
done
