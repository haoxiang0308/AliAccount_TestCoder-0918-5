import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包来获取网络数据
    // 注意：在实际使用中，您需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    // 为了演示，这里我们模拟网络请求
    print('Fetching data from: $url');
    
    // 执行网络请求
    String jsonData = await _performNetworkRequest(url);
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = 'lib/$randomFileName.dart';
    
    // 确保目录存在
    Directory dir = Directory('lib');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    
    // 将数据保存到文件
    File file = File(filePath);
    await file.writeAsString(jsonData);
    
    print('Data saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error: $e');
    rethrow;
  }
}

/// 真实的网络请求函数
Future<String> _performNetworkRequest(String url) async {
  http.Response response = await http.get(Uri.parse(url));
  
  if (response.statusCode == 200) {
    // 如果响应是JSON格式，解析它
    try {
      dynamic responseData = jsonDecode(response.body);
      
      // 将响应数据包装成Dart代码格式
      return '// Generated file containing network data\n\n'
             '/// Network data fetched from $url\n'
             '/// Fetched at: ${DateTime.now().toIso8601String()}\n'
             'const networkData = ${jsonEncode(responseData)};';
    } catch (e) {
      // 如果不是JSON格式，直接保存原始响应
      return '// Generated file containing network data\n\n'
             '/// Network data fetched from $url\n'
             '/// Fetched at: ${DateTime.now().toIso8601String()}\n'
             'const networkData = r\'\'\'${response.body}\'\'\';';
    }
  } else {
    throw Exception('Failed to load data: ${response.statusCode}');
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

/// 使用示例
void main() async {
  try {
    String filePath = await fetchAndSaveNetworkData('https://api.example.com/data');
    print('Successfully saved network data to $filePath');
  } catch (e) {
    print('Failed to fetch and save network data: $e');
  }
}