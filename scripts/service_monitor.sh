#!/bin/bash

echo "================================"
echo "       SERVICE MONITOR"
echo "================================"

echo ""
echo "Current Date:"
date

services=("sshd" "crond" "firewalld")

for service in "${services[@]}"
do
    status=$(systemctl is-active "$service")

    if [ "$status" = "active" ]; then
        echo "OK: $service is running"
    else
        echo "WARNING: $service is $status"
    fi
done

echo ""
echo "Service Monitoring Completed"
echo "================================"