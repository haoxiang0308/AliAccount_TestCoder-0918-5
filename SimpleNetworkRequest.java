import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.time.Duration;
import java.util.Random;

public class SimpleNetworkRequest {
    
    // 模拟网络请求
    public static String fetchNetworkData() {
        try {
            // 使用Java 11的HttpClient发起请求
            HttpClient client = HttpClient.newHttpClient();
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://httpbin.org/get"))
                    .timeout(Duration.ofSeconds(10))
                    .header("User-Agent", "Kotlin-Coroutine-Simulation")
                    .GET()
                    .build();
            
            HttpResponse<String> response = client.send(request, 
                    HttpResponse.BodyHandlers.ofString());
            
            return response.body();
        } catch (IOException | InterruptedException e) {
            return "{'error': '" + e.getMessage() + "'}";
        }
    }
    
    // 生成随机文件名
    public static String generateRandomFileName() {
        Random random = new Random();
        return "network_response_" + System.currentTimeMillis() + "_" + 
               random.nextInt(10000) + ".kt";
    }
    
    // 将内容保存到文件
    public static void saveToFile(String content, String fileName) throws IOException {
        File file = new File(fileName);
        Files.write(file.toPath(), content.getBytes());
        System.out.println("文件已保存到: " + file.getAbsolutePath());
    }
    
    public static void main(String[] args) {
        System.out.println("开始发起网络请求...");
        
        // 发起网络请求
        String response = fetchNetworkData();
        
        System.out.println("收到网络响应 (前200个字符): " + 
                          response.substring(0, Math.min(200, response.length())) + "...");
        
        // 生成随机文件名
        String randomFileName = generateRandomFileName();
        
        // 准备要保存的内容
        String fileContent = String.format(
            "// 网络请求响应结果\n" +
            "// 请求时间: %s\n\n" +
            "val networkResponse = \"%s\"\n\n" +
            "fun main() {\n" +
            "    println(\"网络响应: $networkResponse\")\n" +
            "}",
            new java.util.Date().toString(),
            response.replace("\"", "\\\"").replace("\n", "\\n")
        );
        
        // 保存到随机命名的.kt文件
        try {
            saveToFile(fileContent, randomFileName);
            System.out.println("任务完成！");
        } catch (IOException e) {
            System.err.println("保存文件时出错: " + e.getMessage());
        }
    }
}