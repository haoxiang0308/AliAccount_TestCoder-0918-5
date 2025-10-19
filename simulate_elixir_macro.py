#!/usr/bin/env python3
"""
模拟 Elixir 宏的行为，展示编译时信息收集和保存到随机命名文件的功能。
"""

import datetime
import os
import random
import string
import hashlib


def generate_random_filename():
    """生成随机文件名，模拟 Elixir 宏的行为"""
    # 生成12字节的随机数据（模拟 :crypto.strong_rand_bytes(12)）
    random_bytes = bytearray([random.randint(0, 255) for _ in range(12)])
    # 转换为十六进制字符串（小写，模拟 Base.encode16(case: :lower)）
    hex_string = ''.join(format(b, '02x') for b in random_bytes)
    return f"{hex_string}.ex"


def simulate_compile_time_macro(message, module_name="TestModule", file_path="test.ex", line=10, function="test_function/0"):
    """模拟 Elixir 宏的行为"""
    # 模拟编译时信息收集
    compile_info = {
        "module": module_name,
        "file": file_path,
        "line": line,
        "function": function,
        "message": message,
        "timestamp": datetime.datetime.utcnow().isoformat() + "Z"
    }

    # 打印编译时信息（模拟 IO.puts）
    print(f"Compile-time info: {compile_info}")

    # 生成随机文件名
    random_name = generate_random_filename()

    # 准备要保存的信息
    content = f"""Compile-time information:
Module: {compile_info['module']}
File: {compile_info['file']}
Line: {compile_info['line']}
Function: {compile_info['function']}
Message: {compile_info['message']}
Timestamp: {compile_info['timestamp']}
"""

    # 保存到随机命名的文件
    with open(random_name, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"Saved compile-time info to: {random_name}")
    
    # 返回消息（模拟宏返回值）
    return message


if __name__ == "__main__":
    print("模拟 Elixir 编译时宏的行为")
    print("=" * 50)
    
    # 模拟在不同上下文中的宏调用
    result1 = simulate_compile_time_macro(
        "This is a test message during compilation",
        module_name="TestModule",
        file_path="lib/test.ex",
        line=5,
        function="test_function/0"
    )
    
    print()
    
    result2 = simulate_compile_time_macro(
        "Another compile-time message",
        module_name="AnotherModule",
        file_path="lib/another.ex",
        line=12,
        function="another_test/0"
    )
    
    print(f"\n宏返回值: {result1}, {result2}")
    
    print("\n生成的随机命名文件:")
    for file in os.listdir('.'):
        if file.endswith('.ex') and len(file) == 25:  # 24 hex chars + .ex
            print(f"  - {file}")