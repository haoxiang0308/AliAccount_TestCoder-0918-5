#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage for the root filesystem
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$usage" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${usage}% which is above the ${THRESHOLD}% threshold!"
    # Optionally, you could send an email or log this to a file
    # Example: echo "$(date): Disk usage is ${usage}%" >> /var/log/disk_alert.log
else
    echo "Disk usage is ${usage}%, which is within acceptable limits."
fi