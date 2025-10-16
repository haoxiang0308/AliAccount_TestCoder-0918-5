#!/bin/bash

# 创建一个包含当前用户信息的PowerShell脚本，并保存到随机命名的.ps1文件中

# 生成随机文件名
random_num=$((RANDOM % 99999))
ps1_file="user_info_${random_num}.ps1"

# 创建PowerShell脚本内容
cat > "$ps1_file" << 'EOF'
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
EOF

echo "PowerShell脚本已创建: $ps1_file"
echo "文件内容如下："
cat "$ps1_file"