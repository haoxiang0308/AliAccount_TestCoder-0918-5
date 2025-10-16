# 获取当前用户信息的PowerShell脚本

# 获取当前用户名
$username = $env:USERNAME
# 获取当前用户域（如果适用）
$domain = $env:USERDOMAIN
# 获取用户全名（如果可用）
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
# 获取用户SID
$sid = (New-Object System.Security.Principal.NTAccount($env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
# 获取用户主目录
$homedir = $env:USERPROFILE

# 输出用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $username"
Write-Host "用户域: $domain"
Write-Host "用户全名: $fullname"
Write-Host "用户SID: $sid"
Write-Host "主目录: $homedir"

# 创建包含用户信息的哈希表
$userInfo = @{
    Username = $username
    Domain = $domain
    FullName = $fullname
    SID = $sid
    HomeDirectory = $homedir
    DateTime = Get-Date
}

# 显示用户信息
$userInfo