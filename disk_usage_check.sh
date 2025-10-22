#!/bin/bash

# Check disk usage and alert if over 80%

# Get the disk usage percentage for the root filesystem
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}% which is over the 80% threshold!"
    # Optionally, you can send an email or log this to a file
    # For example: echo "$(date): Disk usage is ${usage}%" >> /var/log/disk_alert.log
else
    echo "Disk usage is ${usage}%, which is within acceptable limits."
fi