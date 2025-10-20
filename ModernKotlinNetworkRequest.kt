/*
 * 使用Ktor客户端的现代Kotlin网络请求示例
 * 需要以下依赖：
 * implementation "org.jetbrains.kotlinx:kotlinx-coroutines-core:1.8.1"
 * implementation "io.ktor:ktor-client-core:2.3.12"
 * implementation "io.ktor:ktor-client-cio:2.3.12"
 */

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

// 创建HTTP客户端
val httpClient = HttpClient {
    // 配置客户端选项
}

// 发起网络请求的函数
suspend fun fetchNetworkData(): String {
    return try {
        val response: HttpResponse = httpClient.get("https://httpbin.org/get") {
            headers {
                append("User-Agent", "Kotlin-Ktor-Client")
            }
        }
        response.bodyAsText()
    } catch (e: Exception) {
        "{'error': '${e.message}'}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random.nextInt(10000)
    val timestamp = System.currentTimeMillis()
    return "network_response_${timestamp}_${random}.kt"
}

// 保存内容到文件
suspend fun saveToFile(content: String, fileName: String) {
    withContext(Dispatchers.IO) {
        File(fileName).writeText(content)
        println("文件已保存到: ${File(fileName).absolutePath}")
    }
}

// 主函数
suspend fun main() {
    try {
        println("开始发起网络请求...")
        
        // 使用协程发起网络请求
        val response = fetchNetworkData()
        
        println("收到网络响应 (前100个字符): ${response.take(100)}...")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 准备要保存的内容
        val fileContent = """
            // 网络请求响应结果
            // 请求时间: ${java.util.Date()}
            
            val networkResponse = "$response"
            
            fun main() {
                println("网络响应: $networkResponse")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToFile(fileContent, randomFileName)
        
        println("任务完成！")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    } finally {
        httpClient.close()
    }
}