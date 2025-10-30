#!/usr/bin/env ruby

# Crear un array con elementos de ejemplo
array = [64, 34, 25, 12, 22, 11, 90, 5]

# Ordenar los elementos del array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_filename = "sorted_array_#{rand(1000..9999)}.txt"

# Guardar el array ordenado en el archivo
File.open(random_filename, 'w') do |file|
  file.puts sorted_array.join(', ')
end

puts "Array ordenado guardado en: #{random_filename}"
puts "Elementos: #{sorted_array.join(', ')}"