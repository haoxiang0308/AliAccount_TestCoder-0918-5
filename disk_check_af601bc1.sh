#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % symbol)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the threshold of ${THRESHOLD}%"
    # Optionally, you could send an email or other notification here
else
    echo "Disk usage is at ${USAGE}%, which is within acceptable limits"
fi