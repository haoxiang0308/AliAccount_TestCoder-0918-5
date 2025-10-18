#!/usr/bin/env elixir

# 加载宏定义
Code.compile_file("compiler_info_macro.ex")

# 创建一个测试模块来使用宏
defmodule TestModule do
  require CompilerInfo

  # 使用宏来打印编译时信息
  CompilerInfo.print_compile_time_info()

  def test_function do
    # 在函数内部也可以使用宏
    CompilerInfo.print_compile_time_info()
    :ok
  end
end

# 调用函数以触发运行时行为
TestModule.test_function()