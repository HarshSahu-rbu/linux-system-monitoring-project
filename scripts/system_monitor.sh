
#!/bin/bash

# Function to display report heading
show_heading() {
    echo "================================"
    echo "     LINUX SYSTEM MONITOR"
    echo "================================"
}

# System Information
hostname_info=$(hostname)
date_info=$(date)
cpu_info=$(uptime)
memory_info=$(free -h)
disk_info=$(df -h /)

# Disk Usage Percentage
disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# CPU Usage Percentage
cpu_usage=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") printf "%.1f",100-$(i-1)}')

# Memory Usage Percentage
memory_usage=$(free | awk '/Mem:/ {printf "%.1f", ($3/$2)*100}')

# CPU Alert
if [ "${cpu_usage%.*}" -ge 80 ]; then
    cpu_status="WARNING: CPU usage is HIGH!"
else
    cpu_status="OK: CPU usage is NORMAL."
fi

# Memory Alert
if [ "${memory_usage%.*}" -ge 80 ]; then
    memory_status="WARNING: Memory usage is HIGH!"
else
    memory_status="OK: Memory usage is NORMAL."
fi

# Log File Path
log_file="$(dirname "$0")/../logs/system_monitor.log"

# Disk Alert
if [ "$disk_usage" -ge 80 ]; then
    disk_status="WARNING: Disk usage is HIGH!"
else
    disk_status="OK: Disk usage is NORMAL."
fi

# Display Report
show_heading

echo "Hostname: $hostname_info"
echo "Date: $date_info"

echo ""
echo "CPU Usage: $cpu_usage%"
echo "$cpu_status"

echo ""
echo "Memory Usage: $memory_usage%"
echo "$memory_status"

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
    echo "CPU Usage: $cpu_usage%"
    echo "CPU Status: $cpu_status"
    echo "Memory Usage: $memory_usage%"
    echo "Memory Status: $memory_status"
    echo "Memory: $memory_info"
    echo "Disk Usage: $disk_usage%"
    echo "Disk Status: $disk_status"
    echo "================================"
    echo ""
} >> "$log_file"

echo "Report saved to log file."
