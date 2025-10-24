# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$currentUserInfo = Get-LocalUser -Name $env:USERNAME

# Display user information
Write-Host "Username: $($currentUserInfo.Name)"
Write-Host "Full Name: $($currentUserInfo.FullName)"
Write-Host "Description: $($currentUserInfo.Description)"
Write-Host "Enabled: $($currentUserInfo.Enabled)"
Write-Host "Password Last Set: $($currentUserInfo.PasswordLastSet)"
Write-Host "Last Logon: $($currentUserInfo.LastLogon)"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Save information to a text file
$output = @"
Username: $($currentUserInfo.Name)
Full Name: $($currentUserInfo.FullName)
Description: $($currentUserInfo.Description)
Enabled: $($currentUserInfo.Enabled)
Password Last Set: $($currentUserInfo.PasswordLastSet)
Last Logon: $($currentUserInfo.LastLogon)
"@ 

$output | Out-File -FilePath "user_info_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
Write-Host "User information saved to file."