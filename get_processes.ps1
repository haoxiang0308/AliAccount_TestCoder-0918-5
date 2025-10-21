# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"
$outputPath = Join-Path $PSScriptRoot $randomName

# Get the list of processes and export to the randomly named file
Get-Process | Out-File -FilePath $outputPath

Write-Host "Process list saved to: $outputPath"