#!/bin/bash
host=&(hostname)
today=$(date +"%y-%m-%d")
user=$(whoami)
echo "Hostname: $host"
echo "Date: $today"
echo "Current User: $user"
echo "Disk Usage:"
df -h /

