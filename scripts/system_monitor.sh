#!/bin/bash

echo "================================"
echo "     LINUX SYSTEM MONITOR"
echo "================================"

echo ""
echo "Hostname:"
hostname

echo ""
echo "Current Date:"
date

echo ""
echo "CPU Load:"
uptime

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "================================"
echo "Monitoring Completed"
echo "================================"