# 获取当前用户信息的PowerShell脚本

# 模拟获取当前用户信息 (在Linux环境下)
$username = $env:USERNAME
$domain = $env:USERDOMAIN
$homedir = $env:USERPROFILE

# 输出用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $username"
Write-Host "用户域: $domain"
Write-Host "主目录: $homedir"

# 创建包含用户信息的哈希表
$userInfo = @{
    Username = $username
    Domain = $domain
    HomeDirectory = $homedir
    DateTime = Get-Date
}

# 显示用户信息
$userInfo
