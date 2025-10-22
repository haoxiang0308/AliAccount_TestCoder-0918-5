#!/bin/bash

# 生成随机文件名的PowerShell脚本
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1)
ps1_filename="${random_name}.ps1"

# 创建PowerShell脚本内容
cat > "$ps1_filename" << 'EOF'
# 获取当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户全名: $env:USERFULLNAME"
Write-Host "用户配置文件路径: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
Write-Host "操作系统: $env:OS"

# 获取更详细的用户信息（如果在域环境中）
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)
    Write-Host "用户SID: $($currentUser.User.Value)"
    Write-Host "是否为管理员: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
} catch {
    Write-Host "无法获取详细用户信息"
}
EOF

echo "PowerShell脚本已创建：$ps1_filename"