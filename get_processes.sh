#!/bin/bash

# Script to get list of processes and save to a file with random name

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Get the list of processes and save to the random file
ps aux > "$random_filename"

echo "Process list saved to: $random_filename"