#!/bin/bash

# Check disk usage and alert if over 80%

THRESHOLD=80

# Get the disk usage percentage (removing the % sign)
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Convert to integer for comparison
USAGE_INT=$(echo $USAGE | sed 's/%//')

if [ $USAGE_INT -gt $THRESHOLD ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "Disk usage is at ${USAGE}%, which is below the ${THRESHOLD}% threshold."
    exit 0
fi