import uuid

def print_hello():
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = f'hello_script_{str(uuid.uuid4())}.py'

# Запись функции в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write("def print_hello():\n    print('Привет, мир!')\n\n# Вызов функции\nprint_hello()\n")

print(f'Функция сохранена в файл: {random_filename}')