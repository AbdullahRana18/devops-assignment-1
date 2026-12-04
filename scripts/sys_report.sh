#!/bin/bash

host=$(hostname)
today=$(date +"%Y-%m-%d")
user=$(whoami)

echo "Hostname: $host"
echo "Date: $today"
echo "Current User: $user"
echo "Disk Usage:"
df -h /
