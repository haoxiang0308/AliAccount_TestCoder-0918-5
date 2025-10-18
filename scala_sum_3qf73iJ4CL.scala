object SumListFunction {
  // Function to sum a list of numbers
  def sumList(numbers: List[Int]): Int = {
    numbers.foldLeft(0)((acc, num) => acc + num)
  }

  // Alternative implementation that works with different numeric types
  def sumListGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
    numbers.foldLeft(numeric.zero)((acc, num) => numeric.plus(acc, num))
  }

  def main(args: Array[String]): Unit = {
    val intList = List(1, 2, 3, 4, 5)
    println(s"Sum of integers: ${sumList(intList)}")

    val doubleList = List(1.5, 2.5, 3.5)
    println(s"Sum of doubles: ${sumListGeneric(doubleList)}")
  }
}