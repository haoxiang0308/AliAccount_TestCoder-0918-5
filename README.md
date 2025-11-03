# PowerShell Script for Process List

This directory contains a PowerShell script that retrieves a list of running processes and saves it to a file with a randomly generated name.

## Script: get_processes.ps1

The script:
1. Generates a random filename using `[System.IO.Path]::GetRandomFileName()`
2. Gets the list of all running processes using `Get-Process`
3. Saves the process information to a text file
4. Outputs the name of the file where the data was saved