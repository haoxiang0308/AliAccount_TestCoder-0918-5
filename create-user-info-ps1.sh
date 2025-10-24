#!/bin/bash

# Script to simulate PowerShell functionality: get current user information and save to a randomly named .ps1 file

echo "Simulating PowerShell script to get current user information and save to a randomly named .ps1 file..."

# Get current user information (simulating PowerShell variables)
USERNAME=$(whoami)
USERDOMAIN=$(hostname)
COMPUTERNAME=$(hostname)
TIMESTAMP=$(date +%s)

# Generate a random filename (simulating PowerShell's Get-Random)
RANDOM_FILE="user_info_$(openssl rand -hex 4).ps1"

# Create the user information content (similar to PowerShell format)
cat > "$RANDOM_FILE" << EOF
Current User Information:
Username: $USERNAME
Domain: $USERDOMAIN
Computer: $COMPUTERNAME
Is Administrator: $(if [ "$EUID" -eq 0 ]; then echo "True"; else echo "False"; fi)
EOF

echo "Current user information has been saved to: $RANDOM_FILE"
cat "$RANDOM_FILE"

echo "Created PowerShell script file: $RANDOM_FILE"