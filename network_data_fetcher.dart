import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 设置请求头
    Map<String, String> headers = {
      'User-Agent': 'Dart Network Data Fetcher 1.0',
      'Accept': 'application/json',
    };
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      String filePath = '/workspace/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10个字符的随机文件名
  String randomString = '';
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}.dart';
}

/// 示例用法
void main() async {
  // 示例：获取一个公开API的数据
  String url = 'https://httpbin.org/json';  // 使用httpbin.org，它通常允许被访问

  try {
    String savedFilePath = await fetchAndSaveData(url);
    print('文件保存成功: $savedFilePath');
    
    // 额外示例：获取另一个URL的数据
    String url2 = 'https://api.github.com/users/octocat';
    String savedFilePath2 = await fetchAndSaveData(url2);
    print('第二个文件保存成功: $savedFilePath2');
  } catch (e) {
    print('操作失败: $e');
  }
}