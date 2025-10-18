defmodule CompilerInfo do
  @moduledoc """
  模块包含用于在编译时收集和打印信息的宏
  """

  defmacro print_compile_time_info do
    quote do
      # 获取当前时间
      compile_time = DateTime.utc_now()
      # 获取文件信息
      file = __ENV__.file
      line = __ENV__.line
      module = __ENV__.module
      function = __ENV__.function

      # 创建编译时信息
      info = %{
        compile_time: compile_time,
        file: file,
        line: line,
        module: module,
        function: function,
        node: Node.self(),
        node_info: :erlang.system_info(:system_version)
      }

      # 打印编译时信息
      IO.puts("编译时信息:")
      IO.puts("  编译时间: #{DateTime.to_string(info.compile_time)}")
      IO.puts("  文件: #{info.file}")
      IO.puts("  行号: #{info.line}")
      if info.module, do: IO.puts("  模块: #{info.module}")
      if info.function, do: IO.puts("  函数: #{inspect(info.function)}")
      IO.puts("  节点: #{info.node}")
      IO.puts("")

      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
      filename = "/workspace/#{random_name}.ex"

      # 将信息保存到文件
      content = """
      # 编译时信息 - #{DateTime.to_string(info.compile_time)}
      # 文件: #{info.file}
      # 行号: #{info.line}
      # 模块: #{inspect(info.module)}
      # 函数: #{inspect(info.function)}
      # 节点: #{info.node}

      compile_info = %{
        compile_time: #{inspect(info.compile_time)},
        file: "#{info.file}",
        line: #{info.line},
        module: #{inspect(info.module)},
        function: #{inspect(info.function)},
        node: #{inspect(info.node)},
        node_info: #{inspect(info.node_info)}
      }

      # 编译时信息内容
      #{inspect(info)}
      """

      File.write!(filename, content)
      IO.puts("编译时信息已保存到: #{filename}")
      
      # 返回信息以便在代码中使用
      unquote(Macro.escape(info))
    end
  end

  @doc """
  生成随机文件名的辅助函数
  """
  def generate_random_filename(extension \\ ".ex") do
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    "/workspace/#{random_name}#{extension}"
  end
end

# 使用示例
defmodule ExampleModule do
  require CompilerInfo

  # 使用宏来打印编译时信息
  CompilerInfo.print_compile_time_info()

  def example_function do
    # 在函数内部也可以使用宏
    CompilerInfo.print_compile_time_info()
    :ok
  end
end