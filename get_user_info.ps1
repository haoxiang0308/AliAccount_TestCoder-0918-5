# PowerShell script to get current user information
$currentUser = $env:USERNAME
$userDomain = $env:USERDOMAIN
$userSID = (Get-WmiObject -Class Win32_ComputerSystem).UserName
$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $currentUser}

Write-Output "Current User Information:"
Write-Output "Username: $currentUser"
Write-Output "Domain: $userDomain"
Write-Output "Full Name: $($userDetails.FullName)"
Write-Output "Description: $($userDetails.Description)"
Write-Output "SID: $((New-Object System.Security.Principal.NTAccount($currentUser)).Translate([System.Security.Principal.SecurityIdentifier]).Value)"