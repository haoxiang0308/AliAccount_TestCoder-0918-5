# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时收集和打印信息，并将其保存到随机命名的.ex文件中。

## 宏功能

`CompilerInfo.print_compile_time_info/0` 宏会：

1. 收集编译时信息（时间、文件、行号、模块、函数等）
2. 在编译时打印这些信息到控制台
3. 将信息保存到一个随机命名的.ex文件中

## 使用方法

要使用这个宏，请按以下步骤操作：

1. 确保你的系统中已安装Elixir
2. 将 `compiler_info_macro.ex` 文件包含在你的项目中
3. 在需要收集编译时信息的地方使用宏

## 代码示例

```elixir
defmodule MyModule do
  require CompilerInfo

  # 在模块级别使用宏
  CompilerInfo.print_compile_time_info()

  def my_function do
    # 在函数内部使用宏
    CompilerInfo.print_compile_time_info()
    :ok
  end
end
```

## 编译时信息内容

宏会收集以下信息：

- 编译时间
- 文件路径
- 行号
- 模块名
- 函数信息
- 节点信息
- Erlang系统版本

## 文件生成

每次宏被调用时，都会生成一个随机命名的.ex文件，文件名格式为16字节的随机十六进制字符串，例如：`a1b2c3d4e5f67890.ex`

## 实现细节

宏使用了Elixir的元编程特性，特别是`quote`和`unquote`来在编译时生成代码。它利用`__ENV__`来获取编译上下文信息，并使用`:crypto.strong_rand_bytes/1`生成安全的随机文件名。