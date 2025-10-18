# 引入我们定义的宏模块
defmodule Example do
  # 需要先引入宏定义
  import CompileTimeLogger

  # 使用宏记录简单的编译时信息
  log_compile_info("这是第一次使用编译时日志宏")
  
  # 使用宏记录详细信息
  log_detailed_compile_info("上下文信息示例")

  def hello do
    # 再次使用宏，这次在函数内部
    log_compile_info("在函数内部记录的编译时信息")
    "Hello, World!"
  end

  def test_detailed do
    # 使用详细信息宏
    log_detailed_compile_info("在函数内部调用详细信息宏")
    "Detailed info logged"
  end
end