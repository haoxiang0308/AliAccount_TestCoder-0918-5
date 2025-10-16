# 网络数据获取器

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 代码说明

`network_data_fetcher.dart` 文件包含以下功能：

1. `fetchAndSaveNetworkData(String url)` - 异步获取指定URL的数据并保存到随机命名的.dart文件中
2. `_generateRandomFileName()` - 生成随机文件名，格式为时间戳_随机字符串.dart

## 依赖

这个程序使用了 `http` 包来处理网络请求。要运行此程序，您需要：

1. 确保已安装Dart SDK
2. 在项目目录下运行 `dart pub get` 来获取依赖
3. 运行程序: `dart network_data_fetcher.dart`

## pubspec.yaml

项目配置文件定义了所需的依赖项：

```yaml
name: network_data_fetcher
description: A Dart program to fetch network data and save to a randomly named .dart file.
version: 1.0.0

environment:
  sdk: ^3.0.0

dependencies:
  http: ^0.13.5

dev_dependencies:
  lints: ^2.0.0
  test: ^1.21.0
```

## 功能特点

- 异步网络请求处理
- 随机文件名生成（包含时间戳和随机字符串）
- 错误处理机制
- 网络响应状态码检查
- 文件异步写入

## 使用示例

程序默认会获取 `https://jsonplaceholder.typicode.com/posts/1` 的数据并保存。