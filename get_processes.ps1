# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename using GUID
$randomFileName = [System.Guid]::NewGuid().ToString() + ".csv"

# Get the list of processes and export to CSV file
Get-Process | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Process list saved to: $randomFileName"