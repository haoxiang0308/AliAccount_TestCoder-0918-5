#!/usr/bin/env python3

import random
import string

# Crear un array con elementos de ejemplo
array = [64, 34, 25, 12, 22, 11, 90, 5]

# Ordenar los elementos del array
sorted_array = sorted(array)

# Generar un nombre de archivo aleatorio
random_filename = f"sorted_array_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.txt"

# Guardar el array ordenado en el archivo
with open(random_filename, 'w') as file:
    file.write(', '.join(map(str, sorted_array)))

print(f"Array ordenado guardado en: {random_filename}")
print(f"Elementos: {', '.join(map(str, sorted_array))}")