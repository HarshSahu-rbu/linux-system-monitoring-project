#!/bin/bash

# Project Directory
project_dir="$(dirname "$0")/.."

# Report Filename with Timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
report_file="$project_dir/reports/system_report_$timestamp.txt"

# CPU and Memory Usage Percentage
cpu_usage=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") printf "%.1f",100-$(i-1)}')

memory_usage=$(free | awk '/Mem:/ {printf "%.1f", ($3/$2)*100}')

# Generate Report
{
    echo "================================"
    echo "       SYSTEM HEALTH REPORT"
    echo "================================"

    echo ""
    echo "Report Date:"
    date

    echo ""
    echo "Hostname:"
    hostname

    echo ""
    echo "System Uptime:"
    uptime

    echo ""
    echo "CPU Usage: $cpu_usage%"

    echo ""
    echo "Memory Usage: $memory_usage%"
    free -h

    echo ""
    echo "Disk Usage:"
    df -h /

    echo ""
    echo "Inode Usage:"
    df -i /

    echo ""
    echo "Network Interface:"
    ip link show enp0s3 | head -n 1

    echo ""
    echo "================================"
    echo "       REPORT COMPLETED"
    echo "================================"

} > "$report_file"

echo "System report generated successfully!"
echo "Report saved at: $report_file"
