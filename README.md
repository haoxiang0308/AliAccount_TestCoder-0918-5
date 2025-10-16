# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 收集编译时信息（模块名、文件路径、行号、时间戳、节点）
- 将信息保存到随机命名的.ex文件中
- 在编译时输出信息到控制台

## 宏定义

`CompileTimeMacro.print_compile_info/0` 宏收集以下信息：

- 模块名称
- 文件路径
- 行号
- 时间戳
- 节点信息

## 使用方法

```elixir
defmodule TestModule do
  require CompileTimeMacro
  
  CompileTimeMacro.print_compile_info()
  
  def hello do
    "Hello from TestModule!"
  end
end
```

## 输出示例

运行代码时，您会看到类似以下的输出：

```
编译时信息已保存到文件: compile_info_1760628270_75399.ex
模块: TestModule
文件: /workspace/compile_time_macro.ex
行号: 55
时间戳: 2025-10-16 15:24:30.287162Z
```

同时会生成一个包含编译时信息的.ex文件：

```elixir
# 编译时信息
# 模块: TestModule
# 文件: /workspace/compile_time_macro.ex
# 行号: 55
# 时间戳: 2025-10-16 15:24:30.194736Z
# 节点: nonode@nohost

compile_time_info = %{
  file: "/workspace/compile_time_macro.ex", 
  line: 55, 
  module: TestModule, 
  node: :nonode@nohost, 
  timestamp: "2025-10-16 15:24:30.194736Z"
}
```

## 随机文件命名

文件名格式为：`compile_info_{timestamp}_{random_number}.ex`

- `timestamp`: 系统时间戳（秒）
- `random_number`: 1到100000之间的随机数