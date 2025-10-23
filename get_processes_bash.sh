#!/bin/bash

# Bash script to get list of processes and save to a file with random name

# Generate a random filename
fileName=$(mktemp --suffix=.txt)

# Get the list of processes and save to the file
ps aux > "$fileName"

echo "Process list saved to $fileName"