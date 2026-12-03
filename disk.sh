#!/bin/bash

# Get the disk usage percentage of the root (/) partition
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Set the limit
LIMIT=80

# Check if usage is greater than or equal to the limit
if [ "$DISK_USAGE" -ge "$LIMIT" ]; then
    echo "WARNING: Disk is full! Current usage: $DISK_USAGE%"
else
    echo "Disk is healthy. Current usage: $DISK_USAGE%"
fi
