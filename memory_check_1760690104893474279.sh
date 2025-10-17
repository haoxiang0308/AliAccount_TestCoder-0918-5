#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "=================================="

# 显示总的内存信息
echo "总内存信息："
free -h
echo ""

# 显示更详细的内存信息
echo "详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""

# 显示内存使用率百分比
echo "内存使用率："
free | awk 'NR==2{printf "内存使用率: %.2f%%\n", $3*100/$2 }'

# 显示占用内存最多的前10个进程
echo ""
echo "占用内存最多的前10个进程："
ps aux --sort=-%mem | head -11

echo ""
echo "报告生成完成。"