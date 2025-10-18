# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于打印编译时信息并将其保存到随机命名的.ex文件中。

## 功能

- 打印编译时的详细信息到控制台
- 将编译时信息保存到随机命名的.ex文件中
- 提供以下信息：
  - 模块名称
  - 函数名称和参数数量
  - 文件路径
  - 行号
  - 时间戳
  - 节点信息
  - Elixir版本
  - OTP版本

## 使用方法

1. 在你的模块中引入宏定义：
```elixir
defmodule YourModule do
  import CompileInfoMacro
  
  def your_function do
    print_compile_info()
    # 你的代码
  end
end
```

2. 每次调用`print_compile_info()`宏时，它会：
   - 在控制台打印编译时信息
   - 创建一个随机命名的.ex文件（如 `compile_info_a1b2c3d4e5f6.ex`）
   - 将编译时信息以Elixir映射格式保存到该文件中

## 示例

运行示例代码：

```bash
elixir example_usage.ex
```

这将输出编译时信息并在控制台显示，同时创建包含相同信息的.ex文件。

## 实现细节

宏使用`__CALLER__`来获取调用方的上下文信息，包括模块、函数、文件和行号。它使用`:crypto.strong_rand_bytes/1`生成随机后缀，以确保文件名的唯一性。