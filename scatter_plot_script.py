import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Генерация случайных данных
x = np.random.randn(100)
y = np.random.randn(100)

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue', alpha=0.6)
plt.title('Диаграмма рассеяния')
plt.xlabel('X значения')
plt.ylabel('Y значения')

# Генерация случайного имени для файла изображения
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"scatter_plot_{random_name}.png"

# Сохранение графика
plt.savefig(filename)
plt.show()

print(f"Диаграмма рассеяния создана и сохранена в {filename}")