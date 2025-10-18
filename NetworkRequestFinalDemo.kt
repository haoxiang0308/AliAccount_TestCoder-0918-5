import kotlin.random.Random
import java.io.File
import java.util.*

/**
 * 演示如何使用Kotlin模拟协程发起网络请求
 * 并将结果保存到随机命名的.kt文件中
 */
class NetworkRequestSimulator {
    
    /**
     * 模拟网络请求
     */
    fun simulateNetworkRequest(url: String, requestId: String): String {
        println("[$requestId] 开始请求: $url")
        
        // 模拟网络延迟
        Thread.sleep((500L..1500L).random())
        
        // 模拟响应
        val response = """{
  "id": "$requestId",
  "url": "$url",
  "status": "success",
  "data": "Sample data from $url",
  "timestamp": ${System.currentTimeMillis()}
}"""
        
        println("[$requestId] 请求完成")
        return response
    }
    
    /**
     * 将内容保存到随机命名的.kt文件
     */
    fun saveToRandomKtFile(content: String): String {
        val timestamp = System.currentTimeMillis()
        val randomSuffix = Random.nextInt(10000, 99999)
        val fileName = "NetworkResult_${timestamp}_$randomSuffix.kt"
        
        val file = File(fileName)
        file.writeText(content)
        
        println("结果已保存到: $fileName")
        return fileName
    }
}

fun main() {
    println("开始演示Kotlin网络请求模拟...")
    
    val simulator = NetworkRequestSimulator()
    
    // 模拟多个并发请求（使用线程模拟协程的并发性）
    val results = mutableListOf<String>()
    val lock = Any()
    
    val threads = listOf(
        Thread {
            val result = simulator.simulateNetworkRequest("https://api.example.com/users", "REQ-001")
            synchronized(lock) { results.add(result) }
        },
        Thread {
            val result = simulator.simulateNetworkRequest("https://api.example.com/posts", "REQ-002")
            synchronized(lock) { results.add(result) }
        },
        Thread {
            val result = simulator.simulateNetworkRequest("https://api.example.com/comments", "REQ-003")
            synchronized(lock) { results.add(result) }
        }
    )
    
    // 启动所有线程
    threads.forEach { it.start() }
    
    // 等待所有线程完成
    threads.forEach { it.join() }
    
    println("\n所有请求已完成，准备保存结果...")
    
    // 创建要保存到文件的内容
    val fileContent = """// 网络请求结果
// 生成时间: ${Date()}

object NetworkResponses {
    val responses = listOf(
        ${results.joinToString(",\n        ") { "\"$it\"" }}
    )
    
    fun printResponses() {
        responses.forEachIndexed { index, response ->
            println("响应 \${index + 1}: \$response")
        }
    }
}

// 打印所有响应
NetworkResponses.printResponses()
"""
    
    // 保存到随机命名的.kt文件
    val savedFile = simulator.saveToRandomKtFile(fileContent)
    
    println("\n演示完成！结果已保存到: $savedFile")
}