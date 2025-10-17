/**
 * Функция фильтрует список строк по заданному критерию.
 * В данном примере фильтрует строки, длина которых больше 3 символов.
 */
fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hi", "hello", "world", "a", "test", "Kotlin")
    val filtered = filterStrings(strings)
    println("Отфильтрованные строки: $filtered")
}