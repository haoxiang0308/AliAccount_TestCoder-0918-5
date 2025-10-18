import kotlinx.coroutines.*

// 简化的网络请求模拟函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        println("发起网络请求...")
        delay(1000) // 模拟网络延迟
        "{'status': 'success', 'data': 'Sample network response', 'timestamp': '${System.currentTimeMillis()}'}"
    }
}

// 保存结果到随机命名的.kt文件
fun saveResultToRandomFile(content: String) {
    val randomFileName = "NetworkResult_${(10000..99999).random()}.kt"
    val file = java.io.File(randomFileName)
    file.writeText(content)
    println("结果已保存到: $randomFileName")
}

fun main() = runBlocking {
    println("Kotlin协程网络请求演示开始...")
    
    // 并发发起多个网络请求
    val request1 = async { performNetworkRequest() }
    val request2 = async { performNetworkRequest() }
    
    // 等待所有请求完成
    val result1 = request1.await()
    val result2 = request2.await()
    
    println("请求1结果: $result1")
    println("请求2结果: $result2")
    
    // 将结果保存到随机命名的.kt文件
    val fileContent = """
        // 网络请求结果
        // 生成时间: ${java.util.Date()}
        
        val request1Result = $result1
        val request2Result = $result2
        
        fun displayResults() {
            println("请求1: $result1")
            println("请求2: $result2")
        }
        
        displayResults()
    """.trimIndent()
    
    saveResultToRandomFile(fileContent)
    
    println("演示完成！")
}