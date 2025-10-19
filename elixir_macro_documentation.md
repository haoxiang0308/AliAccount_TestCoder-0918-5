# Elixir 编译时信息宏

## 功能描述

`CompileTimeMacro` 模块定义了一个名为 `print_and_save_compile_info/1` 的宏，该宏具有以下功能：

1. 在编译时获取并打印编译时信息
2. 将编译时信息保存到随机命名的 `.ex` 文件中
3. 包含模块、文件、行号、函数、消息和时间戳等信息

## 宏定义

```elixir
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
```

## 使用方法

在Elixir项目中使用此宏：

```elixir
defmodule TestModule do
  require CompileTimeMacro
  import CompileTimeMacro

  def test_function do
    print_and_save_compile_info("This is a test message during compilation")
  end
end
```

当编译此模块时，宏会在编译期间执行，打印编译时信息并将其保存到随机命名的 `.ex` 文件中。

## 编译时信息包含

- `module`: 当前模块名称
- `file`: 源代码文件路径
- `line`: 当前行号
- `function`: 当前函数信息
- `message`: 传入的自定义消息
- `timestamp`: UTC时间戳

## 工作流程

1. 宏在编译时被调用
2. 收集编译时上下文信息
3. 将信息打印到控制台
4. 生成一个随机文件名（12字节加密安全随机数转换为十六进制）
5. 将收集的信息写入随机命名的 `.ex` 文件
6. 在控制台输出保存文件的名称
7. 返回传入的消息作为表达式的值

## 注意事项

- 该宏仅在编译时执行，不会影响运行时性能
- 随机文件名确保每次编译都生成唯一的文件
- 使用 `:crypto.strong_rand_bytes/1` 生成加密安全的随机数
- 生成的文件会保存在编译时的工作目录中