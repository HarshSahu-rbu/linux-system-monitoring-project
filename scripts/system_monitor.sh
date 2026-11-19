
#!/bin/bash

# System Information
hostname_info=$(hostname)
date_info=$(date)
cpu_info=$(uptime)
memory_info=$(free -h)
disk_info=$(df -h /)

# Disk Usage Percentage
disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Log File Path
log_file="$(dirname "$0")/../logs/system_monitor.log"

# Disk Alert
if [ "$disk_usage" -ge 80 ]; then
    disk_status="WARNING: Disk usage is HIGH!"
else
    disk_status="OK: Disk usage is NORMAL."
fi

# Display Report
echo "================================"
echo "     LINUX SYSTEM MONITOR"
echo "================================"

echo "Hostname: $hostname_info"
echo "Date: $date_info"

echo ""
echo "CPU Information:"
echo "$cpu_info"

echo ""
echo "Memory Usage:"
echo "$memory_info"

echo ""
echo "Disk Usage:"
echo "$disk_info"

echo ""
echo "$disk_status"

echo ""
echo "Monitoring Completed"

# Save Report in Log File
{
    echo "================================"
    echo "Monitoring Report: $date_info"
    echo "Hostname: $hostname_info"
    echo "CPU: $cpu_info"
    echo "Memory: $memory_info"
    echo "Disk Usage: $disk_usage%"
    echo "Disk Status: $disk_status"
    echo "================================"
    echo ""
} >> "$log_file"

echo "Report saved to log file."
