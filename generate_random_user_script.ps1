# PowerShell script to generate a random-named .ps1 file with user information
# Generate a random filename with .ps1 extension
$randomName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# Define the content for the user info script
$userScriptContent = @'
# PowerShell script to get current user information
$currentUser = $env:USERNAME
$userDomain = $env:USERDOMAIN
$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $currentUser}

Write-Output "Current User Information:"
Write-Output "Username: $currentUser"
Write-Output "Domain: $userDomain"
Write-Output "Full Name: $($userDetails.FullName)"
Write-Output "Description: $($userDetails.Description)"
'@

# Write the content to the randomly named file
$userScriptContent | Out-File -FilePath $randomName -Encoding UTF8

Write-Output "Created user information script: $randomName"