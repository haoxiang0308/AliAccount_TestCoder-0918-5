#!/bin/bash

# 检查系统内存使用情况的脚本
echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "================================"

# 使用free命令获取内存信息
free -h

echo "================================"
# 显示更详细的内存信息
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo "================================"
# 计算并显示内存使用百分比
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
echo "内存使用率: ${mem_percentage}%"

echo "================================"
echo "脚本执行完成"