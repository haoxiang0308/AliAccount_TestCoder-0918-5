import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 95.5,
    'Español': 87.0,
    'Ciencias': 92.3,
    'Historia': 88.7,
    'Inglés': 90.1,
  };

  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Generar un nombre de archivo aleatorio
  String caracteres = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String nombreArchivo = 'calificaciones_';
  
  for (int i = 0; i < 8; i++) {
    nombreArchivo += caracteres[random.nextInt(caracteres.length)];
  }
  nombreArchivo += '.txt';

  // Escribir las calificaciones en el archivo
  File archivo = File(nombreArchivo);
  StringBuffer contenido = StringBuffer();
  
  contenido.writeln('Calificaciones:');
  calificaciones.forEach((materia, calificacion) {
    contenido.writeln('$materia: $calificacion');
  });
  
  archivo.writeAsStringSync(contenido.toString());
  
  print('\nCalificaciones guardadas en el archivo: $nombreArchivo');
}