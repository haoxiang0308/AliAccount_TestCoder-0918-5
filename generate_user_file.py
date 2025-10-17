import toml
import time
import os

# Определяем структуру данных пользователя (аналог Rust-структуры)
user_data = {
    "name": "John Doe",
    "age": 30
}

# Генерируем случайное имя файла на основе текущего времени
filename = f"user_data_{int(time.time())}.toml"

# Сохраняем данные в файл в формате TOML
with open(filename, 'w') as file:
    toml.dump(user_data, file)

print(f"Данные пользователя сохранены в файл: {filename}")
print(f"Содержимое файла:")
with open(filename, 'r') as file:
    print(file.read())