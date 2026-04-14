import kotlinx.coroutines.*
import java.net.URL
import java.io.File
import kotlin.random.Random
import kotlin.uuid.ExperimentalUuidApi
import kotlin.uuid.Uuid

/**
 * 使用 Kotlin 协程发起网络请求，并将响应内容保存到随机命名的 .kt 文件中
 */

// 数据类：表示网络响应
data class NetworkResponse(
    val url: String,
    val statusCode: Int,
    val content: String,
    val timestamp: Long
)

/**
 * 使用协程发起网络请求（阻塞式简化版本，实际项目中建议使用 Ktor 或 OkHttp）
 */
suspend fun fetchUrlContent(url: String): NetworkResponse = withContext(Dispatchers.IO) {
    try {
        val connection = URL(url).openConnection()
        connection.connectTimeout = 10000
        connection.readTimeout = 10000
        
        val statusCode = (connection as? java.net.HttpURLConnection)?.responseCode ?: 200
        val content = connection.inputStream.bufferedReader().use { it.readText() }
        
        NetworkResponse(
            url = url,
            statusCode = statusCode,
            content = content,
            timestamp = System.currentTimeMillis()
        )
    } catch (e: Exception) {
        NetworkResponse(
            url = url,
            statusCode = -1,
            content = "Error: ${e.message}",
            timestamp = System.currentTimeMillis()
        )
    }
}

/**
 * 生成随机文件名
 */
@OptIn(ExperimentalUuidApi::class)
fun generateRandomFileName(): String {
    // 使用 UUID 生成随机文件名
    val randomName = Uuid.random().toString().replace("-", "")
    return "${randomName}.kt"
}

/**
 * 将内容保存到随机命名的 .kt 文件中
 */
fun saveToFile(content: String, directory: String = "."): File {
    val fileName = generateRandomFileName()
    val file = File(directory, fileName)
    
    // 创建文件并写入内容
    file.writeText(content)
    
    println("内容已保存到文件：${file.absolutePath}")
    return file
}

/**
 * 主函数：演示如何使用协程发起网络请求并保存结果
 */
fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 要请求的 URL 列表
    val urls = listOf(
        "https://httpbin.org/get",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com"
    )
    
    // 使用 async 并发发起多个网络请求
    val deferredResponses = urls.map { url ->
        async {
            println("正在请求：$url")
            fetchUrlContent(url)
        }
    }
    
    // 等待所有请求完成
    val responses = deferredResponses.awaitAll()
    
    println("\n所有请求完成，共 ${responses.size} 个响应")
    
    // 将每个响应保存到独立的随机命名文件中
    responses.forEachIndexed { index, response ->
        val fileContent = buildString {
            appendLine("// 网络请求响应 #${index + 1}")
            appendLine("// 请求时间：${java.time.Instant.ofEpochMilli(response.timestamp)}")
            appendLine("// 状态码：${response.statusCode}")
            appendLine("// URL: ${response.url}")
            appendLine("")
            appendLine("/*")
            appendLine(response.content)
            appendLine("*/")
        }
        
        val savedFile = saveToFile(fileContent)
        println("响应 $index: 状态码=${response.statusCode}, 文件大小=${savedFile.length()} bytes")
    }
    
    println("\n所有文件已保存完成！")
}
