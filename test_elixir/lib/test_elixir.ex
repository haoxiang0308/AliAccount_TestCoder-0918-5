defmodule TestElixir do
  @moduledoc """
  A test module to demonstrate the compile-time macro.
  """
  
  # 首先需要引入宏定义
  require CompileTimeMacro
  import CompileTimeMacro

  def test_function do
    print_and_save_compile_info("This is a test message during compilation")
  end
  
  def another_test do
    print_and_save_compile_info("Another compile-time message")
  end
end