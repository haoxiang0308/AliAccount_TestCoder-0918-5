# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("   |")
  for i in 1..size:
    stdout.write(" ")
    stdout.write($i)
    # Выравнивание по ширине 4 символа
    for _ in 0..(3 - len($i)):
      stdout.write(" ")
  echo ""
  
  # Печатаем разделитель
  stdout.write("---|")
  for _ in 1..size:
    stdout.write("----")
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(($i) & "  |")
    for j in 1..size:
      let result = i * j
      stdout.write(" ")
      stdout.write($result)
      # Выравнивание по ширине 4 символа
      for _ in 0..(3 - len($result)):
        stdout.write(" ")
    echo ""

# Пример использования
printMultiplicationTable(10)