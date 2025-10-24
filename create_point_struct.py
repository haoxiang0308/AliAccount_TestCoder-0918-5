import struct
import random
import string

# Определяем "структуру" точки в Python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point(x={self.x}, y={self.y})"

# Создаем экземпляр структуры Point
point = Point(3.5, 7.2)
print(point)

# Генерируем случайное имя файла
random_name = "point_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".bin"

# Сохраняем данные в файл
with open(random_name, 'wb') as file:
    # Упаковываем координаты точки как 32-битные числа с плавающей точкой
    data = struct.pack('ff', point.x, point.y)
    file.write(data)

print(f"Данные точки сохранены в файл: {random_name}")