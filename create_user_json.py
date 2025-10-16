import json
import random
import string

# Определяем класс, аналогичный Rust-структуре User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("Alice", 30)

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".json"

# Сохраняем данные пользователя в файл в формате JSON
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump({"name": user.name, "age": user.age}, f, ensure_ascii=False, indent=4)

print(f"Данные пользователя сохранены в файл: {random_filename}")