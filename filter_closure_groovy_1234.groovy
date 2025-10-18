// Замыкание Groovy для фильтрации списка
def filterClosure = { list ->
    return list.findAll { it % 2 == 0 } // Фильтрация четных чисел
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers)
println "Оригинальный список: ${numbers}"
println "Четные числа: ${evenNumbers}"