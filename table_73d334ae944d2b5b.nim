proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Выводим заголовочную строку с номерами столбцов
  stdout.write("   |")
  for j in 1..n:
    stdout.write align($j, 4)
  stdout.write("\n")
  
  # Выводим разделительную линию
  stdout.write("---+")
  for j in 1..n:
    stdout.write("----")
  stdout.write("\n")
  
  # Выводим строки таблицы
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($(i * j), 4)
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)