fun filterStrings(stringList: List<String>, minLength: Int): List<String> {
    return stringList.filter { it.length >= minLength }
}

// Пример использования:
fun main() {
    val strings = listOf("hello", "hi", "kotlin", "programming", "fun")
    val filtered = filterStrings(strings, 4)
    println(filtered) // Выведет: [hello, kotlin, programming]
}