import random
import string


def invertir_lista_y_guardar(lista):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    Args:
        lista: La lista a invertir
        
    Returns:
        str: El nombre del archivo creado
    """
    # Invertir la lista
    lista_invertida = lista[::-1]
    
    # Generar nombre aleatorio
    nombre_archivo = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.txt'
    
    # Guardar la lista invertida en el archivo
    with open(nombre_archivo, 'w') as f:
        f.write(str(lista_invertida))
    
    return nombre_archivo


# Ejemplo de uso
if __name__ == "__main__":
    mi_lista = [1, 2, 3, 4, 5]
    archivo_creado = invertir_lista_y_guardar(mi_lista)
    print(f"Lista invertida guardada en: {archivo_creado}")
