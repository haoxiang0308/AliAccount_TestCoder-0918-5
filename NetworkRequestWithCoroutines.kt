import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数，使用Kotlin协程
suspend fun fetchNetworkData(url: String): String {
    println("开始请求网络数据: $url")
    
    // 使用 withContext 将工作切换到 IO 调度器
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(2000)
        
        // 模拟返回的网络数据
        val response = "模拟响应数据 from $url at ${Date()}"
        println("网络请求完成: $url")
        response
    }
}

// 将内容保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    // 生成随机文件名
    val randomFileName = "NetworkResult_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    
    // 写入内容到文件
    file.writeText(content)
    println("结果已保存到文件: $randomFileName")
    
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("开始执行协程网络请求...")
    
    try {
        // 并发发起多个网络请求
        val requests = listOf(
            async { fetchNetworkData("https://api.example.com/data1") },
            async { fetchNetworkData("https://api.example.com/data2") },
            async { fetchNetworkData("https://api.example.com/data3") }
        )
        
        // 等待所有请求完成
        val results = requests.awaitAll()
        
        // 创建要保存到随机命名文件的内容
        val fileContent = """
            // 网络请求结果文件
            // 生成时间: ${Date()}
            
            fun getNetworkResults(): List<String> {
                return listOf(
                    ${results.map { "\"$it\"" }.joinToString(",\n                    ")}
                )
            }
            
            fun displayResults() {
                println("网络请求结果:")
                getNetworkResults().forEachIndexed { index, result ->
                    println("请求 \${index + 1}: \$result")
                }
            }
            
            fun main() {
                displayResults()
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(fileContent)
        println("协程网络请求完成，结果已保存到: $fileName")
        
    } catch (e: Exception) {
        println("网络请求过程中发生错误: ${e.message}")
        e.printStackTrace()
    }
}