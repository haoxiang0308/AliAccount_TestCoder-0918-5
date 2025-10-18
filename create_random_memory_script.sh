#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N | cut -c1-10).sh"

# Create the memory check script with random name
cat > "$random_name" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory() {
    echo "Memory Usage Information:"
    echo "========================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "========================"
    
    # Calculate memory usage percentage
    mem_usage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
    echo "Memory Usage: $mem_usage"
}

# Call the function
check_memory
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created: $random_name"