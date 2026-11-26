#!/bin/bash

# Alert Log File
log_file="$(dirname "$0")/../logs/alerts.log"

# Current Date and Time
timestamp=$(date)

# CPU Usage Percentage
cpu_usage=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") printf "%.1f",100-$(i-1)}')

# CPU Alert
if [ "${cpu_usage%.*}" -ge 80 ]; then
    echo "$timestamp - WARNING: CPU usage is HIGH: $cpu_usage%" | tee -a "$log_file"
else
    echo "OK: CPU usage is NORMAL: $cpu_usage%"
fi

# Memory Usage Percentage
memory_usage=$(free | awk '/Mem:/ {printf "%.1f", ($3/$2)*100}')

# Memory Alert
if [ "${memory_usage%.*}" -ge 80 ]; then
    echo "$timestamp - WARNING: Memory usage is HIGH: $memory_usage%" | tee -a "$log_file"
else
    echo "OK: Memory usage is NORMAL: $memory_usage%"
fi

# Disk Usage Percentage
disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Disk Alert
if [ "$disk_usage" -ge 80 ]; then
    echo "$timestamp - WARNING: Disk usage is HIGH: $disk_usage%" | tee -a "$log_file"
else
    echo "OK: Disk usage is NORMAL: $disk_usage%"
fi


