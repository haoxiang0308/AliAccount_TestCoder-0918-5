import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

// 使用协程发起网络请求的函数
suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
    val connection = URL(url).openConnection() as HttpURLConnection
    try {
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            connection.inputStream.bufferedReader().use { it.readText() }
        } else {
            "错误: HTTP $responseCode"
        }
    } finally {
        connection.disconnect()
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 1..10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.$extension"
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 发起网络请求
    val result = fetchNetworkData("https://httpbin.org/get")
    println("网络请求完成")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 创建包含网络请求结果的Kotlin代码
    val kotlinCode = """
        // 通过网络请求生成的Kotlin代码
        fun getNetworkResult(): String {
            return "${result.replace("\"", "\\\"").replace("\n", "\\n")}"
        }
        
        fun main() {
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 将代码保存到随机命名的文件中
    val file = File("/workspace/$randomFileName")
    file.writeText(kotlinCode)
    
    println("已将内容保存到文件: $randomFileName")
    
    // 验证文件是否创建成功
    if(file.exists()) {
        println("文件创建成功！文件大小: ${file.length()} 字节")
    } else {
        println("文件创建失败！")
    }
}