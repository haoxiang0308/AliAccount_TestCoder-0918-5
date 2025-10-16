// Scala function to sum a list of numbers
def sumNumbers(numbers: List[Int]): Int = {
  numbers.sum
}

// Alternative implementation for generic numeric types
def sumNumbersGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
  numbers.foldLeft(numeric.zero)(numeric.plus)
}

// Example usage
val nums = List(1, 2, 3, 4, 5)
println(s"Sum of $nums is: ${sumNumbers(nums)}")

val nums2 = List(10, 20, 30)
println(s"Sum of $nums2 is: ${sumNumbersGeneric(nums2)}")