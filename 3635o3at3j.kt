import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.io.IOException

class NetworkRequestHandler {
    private val client = OkHttpClient()
    
    // 使用Kotlin协程发起网络请求
    suspend fun fetchData(url: String): String = withContext(Dispatchers.IO) {
        try {
            val request = Request.Builder()
                .url(url)
                .build()
            
            client.newCall(request).execute().use { response ->
                if (!response.isSuccessful) {
                    throw IOException("Unexpected response code: ${response.code}")
                }
                response.body?.string() ?: ""
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    // 示例用法
    suspend fun performNetworkRequest() {
        val result = fetchData("https://httpbin.org/get")
        println("网络请求结果: $result")
        
        // 将结果保存到文件
        saveResultToFile(result)
    }
    
    private fun saveResultToFile(result: String) {
        val timestamp = System.currentTimeMillis()
        val fileName = "network_result_${timestamp}.txt"
        File(fileName).writeText("Network Request Result:
$result")
        println("结果已保存到: $fileName")
    }
}

suspend fun main() {
    val handler = NetworkRequestHandler()
    handler.performNetworkRequest()
}
