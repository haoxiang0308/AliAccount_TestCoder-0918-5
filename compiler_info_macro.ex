defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个Elixir宏来打印编译时信息，并将其保存到随机命名的.ex文件中。
  """

  defmacro print_compile_time_info(module_name \\ nil) do
    # 获取当前时间戳作为编译时间
    compile_time = DateTime.utc_now()
    # 获取当前模块名（如果没有提供）
    actual_module_name = module_name || __CALLER__.module
    file_name = generate_random_filename()
    
    # 编译时信息
    info = %{
      module: actual_module_name,
      compile_time: compile_time,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(info.module)}")
    IO.puts("编译时间: #{info.compile_time}")
    IO.puts("节点: #{info.node}")
    IO.puts("Elixir版本: #{info.elixir_version}")
    IO.puts("OTP版本: #{info.otp_version}")
    IO.puts("==================")
    
    # 保存信息到文件
    save_info_to_file(info, file_name)
    
    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      unquote(Macro.escape(info))
    end
  end
  
  defp generate_random_filename do
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    "compile_info_#{random_suffix}.ex"
  end
  
  defp save_info_to_file(info, file_name) do
    content = """
    # 编译时信息
    # 生成时间: #{info.compile_time}
    
    %{
      module: #{inspect(info.module)},
      compile_time: #{inspect(info.compile_time)},
      node: #{inspect(info.node)},
      elixir_version: "#{info.elixir_version}",
      otp_version: "#{info.otp_version}"
    }
    """
    
    File.write!(file_name, content)
    IO.puts("编译时信息已保存到文件: #{file_name}")
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro
  
  # 调用宏来打印和保存编译时信息
  compile_info = CompilerInfoMacro.print_compile_time_info(__MODULE__)
  
  def get_compile_info do
    unquote(Macro.escape(compile_info))
  end
end