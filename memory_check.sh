#!/bin/bash

# Script to check system memory usage and save to a random named file

# Get memory usage information
memory_info=$(free -h)

# Create a random filename
random_name="memory_usage_$(date +%s)_$$.sh"

# Save memory information to the random named file
echo "# Memory Usage Report - $(date)" > "$random_name"
echo "$memory_info" >> "$random_name"

echo "Memory usage information saved to: $random_name"
cat "$random_name"