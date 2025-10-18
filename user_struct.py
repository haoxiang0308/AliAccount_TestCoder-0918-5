import random
import string
from datetime import datetime

class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def generate_random_filename():
    # Генерация случайного имени файла
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"user_data_{timestamp}_{random_string}.txt"

def main():
    user = User("John Doe", 30)
    
    filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(f"Имя: {user.name}\n")
        file.write(f"Возраст: {user.age}\n")
    
    print(f"Данные пользователя сохранены в файл: {filename}")

if __name__ == "__main__":
    main()