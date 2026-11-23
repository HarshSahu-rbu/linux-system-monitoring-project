#!/bin/bash

echo "================================"
echo "        DISK MONITOR"
echo "================================"

echo ""
echo "Current Date:"
date

echo ""
echo "Disk Usage:"
df -h /

disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo ""
echo "Disk Usage Percentage: $disk_usage%"

if [ "$disk_usage" -ge 80 ]; then
    echo "WARNING: Disk usage is HIGH!"
else
    echo "OK: Disk usage is NORMAL."
fi

echo ""
echo "Inode Usage:"
df -i /

echo ""
echo "Disk Monitoring Completed"
echo "================================"
