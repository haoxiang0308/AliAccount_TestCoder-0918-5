defmodule CompileTimeLogger do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro log_compile_info(message) do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(999999)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    
    # 准备要写入文件的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.to_string(DateTime.utc_now())}
    # 信息内容: #{inspect(message)}
    
    # 这个文件是通过宏在编译时生成的
    defmodule CompileInfo do
      def get_info, do: #{inspect(message)}
      def generated_at, do: ~U[#{DateTime.to_iso8601(DateTime.utc_now())}]
    end
    """

    # 写入文件
    File.write!(filename, content)
    IO.puts("已将编译时信息保存到文件: #{filename}")

    # 返回宏的AST，这里我们简单返回传入的消息
    quote do
      unquote(message)
    end
  end

  # 另一个宏示例，记录更详细的信息
  defmacro log_detailed_compile_info(context \\ nil) do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(999999)
    filename = "detailed_compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      context: context,
      timestamp: DateTime.utc_now()
    }

    # 打印信息
    IO.inspect(compile_info, label: "编译时详细信息")

    # 准备文件内容
    content = """
    # 详细编译时信息
    # 生成时间: #{DateTime.to_string(DateTime.utc_now())}
    
    defmodule DetailedCompileInfo do
      def get_info do
        unquote(Macro.to_string(compile_info))
      end
      
      def get_compiled_module, do: #{inspect(compile_info.module)}
      def get_file, do: #{inspect(compile_info.file)}
      def get_line, do: #{inspect(compile_info.line)}
      def get_function, do: #{inspect(compile_info.function)}
      def get_context, do: #{inspect(compile_info.context)}
      def generated_at, do: ~U[#{DateTime.to_iso8601(DateTime.utc_now())}]
    end
    """

    # 写入文件
    File.write!(filename, content)
    IO.puts("已将详细编译时信息保存到文件: #{filename}")

    # 返回宏的AST
    quote do
      unquote(Macro.to_string(compile_info))
    end
  end
end