#!/bin/bash

# Log File Path
log_file="$(dirname "$0")/../logs/app.log"

# Check if log file exists
if [ ! -f "$log_file" ]; then
    echo "ERROR: Log file not found!"
    exit 1
fi

# Count Log Messages
error_count=$(grep -c "ERROR" "$log_file")
warning_count=$(grep -c "WARNING" "$log_file")
info_count=$(grep -c "INFO" "$log_file")

# Display Log Analysis Report
echo "================================"
echo "       LOG ANALYSIS REPORT"
echo "================================"

echo "Total Errors: $error_count"
echo "Total Warnings: $warning_count"
echo "Total Info Messages: $info_count"

echo "================================"
echo "Log Analysis Completed"