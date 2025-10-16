import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('开始获取网络数据: $url');
    
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('网络请求失败，状态码: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    print('网络数据获取成功，数据长度: ${responseBody.length}');
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 保存数据到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 使用示例
void main() async {
  // 示例：获取JSONPlaceholder的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('完成！数据已保存到: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}