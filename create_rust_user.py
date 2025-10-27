import random
import string
import os
from datetime import datetime

# Генерируем Rust-код со структурой пользователя
rust_code = '''// Структура пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}
'''

# Сохраняем код в файл
with open('/workspace/user_struct.rs', 'w') as f:
    f.write(rust_code)

print("Структура Rust сохранена в файл user_struct.rs")

# Создаем экземпляр пользователя и сохраняем в файл со случайным именем
def generate_random_filename():
    # Генерируем случайное имя файла
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"user_data_{timestamp}_{random_string}.txt"

# Данные пользователя
user_name = "Alice"
user_age = 30

# Генерируем случайное имя файла
random_filename = generate_random_filename()

# Сохраняем данные пользователя в файл
with open(random_filename, 'w') as f:
    f.write(f"Name: {user_name}\n")
    f.write(f"Age: {user_age}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")
print(f"Содержимое файла {random_filename}:")
with open(random_filename, 'r') as f:
    print(f.read())