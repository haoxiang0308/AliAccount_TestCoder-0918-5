/**
 * Функция фильтрует список строк, оставляя только те, 
 * которые начинаются с заглавной буквы.
 */
fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.isNotEmpty() && it[0].isUpperCase() }
}

// Пример использования
fun main() {
    val strings = listOf("Hello", "world", "Kotlin", "programming", "Language")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [Hello, Kotlin, Language]
}