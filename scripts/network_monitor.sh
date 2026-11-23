#!/bin/bash

echo "================================"
echo "       NETWORK MONITOR"
echo "================================"

echo ""
echo "Current Date:"
date

echo ""
echo "Gateway Connectivity:"
if ping -c 2 -W 2 192.168.1.1 > /dev/null 2>&1; then
    echo "OK: Gateway is reachable"
else
    echo "WARNING: Gateway is unreachable"
fi

echo ""
echo "Internet Connectivity:"
if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "OK: Internet IP is reachable"
else
    echo "WARNING: Internet IP is unreachable"
fi

echo ""
echo "Network Interface Status:"
ip link show enp0s3 | head -n 1

echo ""
echo "Network Errors:"
ip -s link show enp0s3 | awk '
/RX:/ {getline; rx=$3}
/TX:/ {getline; tx=$3}
END {
    print "RX Errors:", rx
    print "TX Errors:", tx
}'

echo ""
echo "Network Monitoring Completed"
echo "================================"
