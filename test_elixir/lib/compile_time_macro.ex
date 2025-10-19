defmodule CompileTimeMacro do
  defmacro print_and_save_compile_info(message) do
    # 获取编译时信息
    compile_info = %{
      module: __MODULE__,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      message: message,
      timestamp: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("Compile-time info: #{inspect(compile_info)}")

    # 生成随机文件名
    random_name = 
      12 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 准备要保存的信息
    content = 
      "Compile-time information:\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "File: #{compile_info.file}\n" <>
      "Line: #{compile_info.line}\n" <>
      "Function: #{inspect(compile_info.function)}\n" <>
      "Message: #{compile_info.message}\n" <>
      "Timestamp: #{compile_info.timestamp}\n"

    # 保存到随机命名的文件
    File.write(random_name, content)
    IO.puts("Saved compile-time info to: #{random_name}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir表达式
    quote do
      unquote(message)
    end
  end
end

# 示例使用
defmodule TestModule do
  import CompileTimeMacro

  def test_function do
    print_and_save_compile_info("This is a test message during compilation")
  end
end