# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"
$fullPath = Join-Path -Path $PWD -ChildPath $randomFileName

# 获取当前用户信息
$username = $env:USERNAME
$domain = $env:USERDOMAIN
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
$sid = (New-Object System.Security.Principal.NTAccount($env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
$homedir = $env:USERPROFILE

# 创建包含用户信息的哈希表
$userInfo = @{
    Username = $username
    Domain = $domain
    FullName = $fullname
    SID = $sid
    HomeDirectory = $homedir
    DateTime = Get-Date
}

# 将用户信息保存到随机命名的.ps1文件中
$userInfo | Out-File -FilePath $fullPath -Encoding UTF8

Write-Host "当前用户信息已保存到文件: $fullPath"
Write-Host "文件内容如下："
Get-Content $fullPath