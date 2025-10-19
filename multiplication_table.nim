proc printMultiplicationTable(n: int) =
  ## Prints an n x n multiplication table
  # Print header row
  stdout.write("   |")
  for i in 1..n:
    stdout.write align($i, 4)
  echo ""
  
  # Print separator
  stdout.write("---|")
  for i in 1..n:
    stdout.write("----")
  echo ""
  
  # Print table rows
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($(i*j), 4)
    echo ""

# Example usage
printMultiplicationTable(10)