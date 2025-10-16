object NumberSummer {
  // Function to sum a list of numbers
  def sumList(numbers: List[Double]): Double = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListWithFold(numbers: List[Double]): Double = {
    numbers.foldLeft(0.0)(_ + _)
  }
  
  // Example usage
  def main(args: Array[String]): Unit = {
    val numberList = List(1.0, 2.0, 3.0, 4.0, 5.0)
    println(s"Sum of $numberList is: ${sumList(numberList)}")
    
    val emptyList = List[Double]()
    println(s"Sum of empty list is: ${sumList(emptyList)}")
    
    val mixedNumbers = List(-1.5, 2.7, 3.3, -0.5)
    println(s"Sum of $mixedNumbers is: ${sumList(mixedNumbers)}")
  }
}