#!/bin/bash

# Bash script to get list of processes and save to a file with random name

# Generate a random filename
randomFileName=$(mktemp --suffix=.txt)

# Get the list of processes and save to the randomly named file
ps aux > "$randomFileName"

echo "Process list saved to $randomFileName"