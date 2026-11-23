#!/bin/bash

echo "================================"
echo "       PROCESS MONITOR"
echo "================================"

echo ""
echo "Current Date:"
date

echo ""
echo "Top 10 CPU Consuming Processes:"
ps aux --sort=-%cpu | head -n 11

echo ""
echo "Top 10 Memory Consuming Processes:"
ps aux --sort=-%mem | head -n 11

echo ""
echo "Total Running Processes:"
ps aux | wc -l

echo ""
echo "Process Monitoring Completed"
echo "================================"