// Función Scala que demuestra pattern matching
def matchExample(x: Int): String = x match {
  case 1 => "Uno"
  case 2 => "Dos"
  case 3 => "Tres"
  case _ if x < 0 => "Número negativo"
  case _ => "Otro número"
}

// Ejemplo con tipos de datos personalizados
sealed trait Forma
case class Circulo(radio: Double) extends Forma
case class Rectangulo(ancho: Double, alto: Double) extends Forma
case class Triangulo(base: Double, altura: Double) extends Forma

def area(forma: Forma): Double = forma match {
  case Circulo(r) => math.Pi * r * r
  case Rectangulo(w, h) => w * h
  case Triangulo(b, h) => 0.5 * b * h
}

// Ejemplo con listas
def matchLista(lista: List[Int]): String = lista match {
  case Nil => "Lista vacía"
  case head :: Nil => s"Lista con un elemento: $head"
  case first :: second :: _ => s"Lista con al menos dos elementos, primeros dos: $first, $second"
}

// Ejemplo de uso
@main def main(): Unit = {
  println(matchExample(2))  // Imprime: Dos
  println(matchExample(-5)) // Imprime: Número negativo
  println(matchExample(10)) // Imprime: Otro número
  
  val circulo = Circulo(5.0)
  val rectangulo = Rectangulo(4.0, 6.0)
  println(area(circulo))     // Imprime: área del círculo
  println(area(rectangulo))  // Imprime: área del rectángulo
  
  println(matchLista(List()))          // Imprime: Lista vacía
  println(matchLista(List(10)))        // Imprime: Lista con un elemento: 10
  println(matchLista(List(1, 2, 3)))   // Imprime: Lista con al menos dos elementos, primeros dos: 1, 2
}