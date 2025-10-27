import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 是要获取数据的网络地址
/// [directory] 是保存文件的目录，默认为当前目录
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('开始获取网络数据: $url');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      print('网络请求成功，状态码: ${response.statusCode}');
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到文件: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8-12个字符的随机字符串
  int length = 8 + random.nextInt(5); // 8-12个字符
  StringBuffer buffer = StringBuffer();
  
  for (int i = 0; i < length; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例用法
Future<void> main() async {
  // 示例：获取JSONPlaceholder的用户数据
  try {
    String savedFilePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users',
      directory: '/workspace'
    );
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('操作失败: $e');
  }
  
  // 也可以尝试获取其他API数据
  try {
    String savedFilePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts',
      directory: '/workspace'
    );
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('操作失败: $e');
  }
}