import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Ciencias': 92.0,
    'Historia': 78.5,
    'Literatura': 88.0,
    'Arte': 95.5,
  };

  // Generar un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardar el Map en un archivo
  File archivo = File(nombreArchivo);
  try {
    archivo.writeAsStringSync(calificaciones.toString());
    print('Calificaciones guardadas en: $nombreArchivo');
    print('Contenido del archivo:');
    print(calificaciones);
  } catch (e) {
    print('Error al escribir en el archivo: $e');
  }
}

String generarNombreAleatorio() {
  var random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
  String numeros = '0123456789';
  String caracteres = letras + numeros;
  
  String nombre = 'calificaciones_';
  for (int i = 0; i < 10; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  nombre += '.txt';
  
  return nombre;
}