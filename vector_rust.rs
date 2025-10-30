use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut mi_vector = Vec::new();
    mi_vector.push(10);
    mi_vector.push(20);
    mi_vector.push(30);
    mi_vector.push(40);
    mi_vector.push(50);
    
    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (indice, elemento) in mi_vector.iter().enumerate() {
        println!("Índice {}: {}", indice, elemento);
    }
    
    // Generar un nombre de archivo aleatorio basado en la marca de tiempo
    let tiempo = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener la marca de tiempo");
    let nombre_archivo = format!("vector_salida_{}.txt", tiempo.as_secs());
    
    // Guardar el vector en un archivo
    let mut archivo = File::create(&nombre_archivo)
        .expect("No se pudo crear el archivo");
    
    writeln!(archivo, "Elementos del vector:").expect("No se pudo escribir en el archivo");
    for (indice, elemento) in mi_vector.iter().enumerate() {
        writeln!(archivo, "Índice {}: {}", indice, elemento).expect("No se pudo escribir en el archivo");
    }
    
    println!("Vector guardado en el archivo: {}", nombre_archivo);
}