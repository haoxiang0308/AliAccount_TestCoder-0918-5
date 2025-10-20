import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络数据
        "{'status': 'success', 'data': 'Sample network response'}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "network_response_${System.currentTimeMillis()}_${random.nextInt(10000)}.kt"
    return fileName
}

// 将内容保存到文件
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已保存到: ${file.absolutePath}")
}

fun main() = runBlocking {
    try {
        println("开始发起网络请求...")
        
        // 发起网络请求
        val response = fetchNetworkData()
        
        println("收到网络响应: $response")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 准备要保存的内容
        val fileContent = """
            // 网络请求响应结果
            // 请求时间: ${Date()}
            
            val networkResponse = "$response"
            
            fun main() {
                println("网络响应: \$networkResponse")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToFile(fileContent, randomFileName)
        
        println("任务完成！")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}