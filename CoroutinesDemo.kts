#!/usr/bin/env kotlin

import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun simulateNetworkRequest(requestId: String): String {
    return withContext(Dispatchers.IO) {
        println("[$requestId] 开始网络请求...")
        delay(800L) // 模拟网络延迟
        "{'id': '$requestId', 'status': 'completed', 'data': 'Response data for $requestId', 'timestamp': '${System.currentTimeMillis()}'}"
    }
}

// 将内容保存到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val timestamp = System.currentTimeMillis()
    val randomNum = (1000..9999).random()
    val fileName = "NetworkResult_${timestamp}_$randomNum.kt"
    
    val file = java.io.File(fileName)
    file.writeText(content)
    
    println("结果已保存到文件: $fileName")
    return
}

println("开始演示Kotlin协程网络请求...")

runBlocking {
    // 并发发起多个网络请求
    val requests = listOf(
        async { simulateNetworkRequest("REQ-001") },
        async { simulateNetworkRequest("REQ-002") },
        async { simulateNetworkRequest("REQ-003") }
    )
    
    // 等待所有请求完成
    val results = requests.awaitAll()
    
    println("\n所有请求已完成:")
    results.forEachIndexed { index, result ->
        println("请求 ${index + 1}: $result")
    }
    
    // 创建要保存的内容
    val fileContent = """// 网络请求结果
// 生成时间: ${java.util.Date()}

object NetworkResults {
    val results = listOf(
        ${results.joinToString(",\n        ")}
    )
    
    fun printResults() {
        results.forEachIndexed { index, result ->
            println("结果 \${index + 1}: \$result")
        }
    }
}

// 打印结果
NetworkResults.printResults()
"""
    
    // 保存到随机命名的.kt文件
    saveToRandomKtFile(fileContent)
    
    println("\n演示完成！")
}