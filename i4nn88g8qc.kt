/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param inputList список строк для фильтрации
 * @param filterCriteria лямбда-выражение, определяющее критерий фильтрации
 * @return отфильтрованный список строк
 */
fun filterStrings(inputList: List<String>, filterCriteria: (String) -> Boolean): List<String> {
    return inputList.filter(filterCriteria)
}

// Пример использования:
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "filter")
    
    // Фильтрация строк, длина которых больше 5
    val filteredByLength = filterStrings(strings) { it.length > 5 }
    println("Строки с длиной больше 5: $filteredByLength")
    
    // Фильтрация строк, которые содержат букву 'o'
    val filteredByContent = filterStrings(strings) { it.contains('o') }
    println("Строки, содержащие 'o': $filteredByContent")
    
    // Фильтрация строк, начинающихся с определенной буквы
    val filteredByStart = filterStrings(strings) { it.startsWith('k') }
    println("Строки, начинающиеся с 'k': $filteredByStart")
}