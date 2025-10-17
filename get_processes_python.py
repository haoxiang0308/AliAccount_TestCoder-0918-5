#!/usr/bin/env python3
"""
Python script to get list of processes and save to a file with random name.
This serves as an alternative to the PowerShell script since PowerShell is not available.
"""

import psutil
import csv
import uuid
import os

def get_processes_to_csv():
    """Get list of processes and save to CSV file with random name."""
    # Generate a random filename
    random_filename = f"processes_{uuid.uuid4()}.csv"
    
    # Get list of processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status', 'memory_percent', 'cpu_percent']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Handle cases where process disappears or access is denied
            continue
    
    # Write to CSV file
    with open(random_filename, 'w', newline='', encoding='utf-8') as csvfile:
        if processes:
            fieldnames = processes[0].keys()
            writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
            
            writer.writeheader()
            for proc in processes:
                writer.writerow(proc)
    
    print(f"Process list saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    get_processes_to_csv()