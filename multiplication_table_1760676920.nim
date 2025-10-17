proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of the specified size (default 10x10)
  
  # Helper function for padding
  proc padLeft(s: string, width: int): string =
    result = s
    while result.len < width:
      result = " " & result

  # Print header row
  stdout.write(padLeft("", 3) & "|")
  for i in 1..size:
    stdout.write padLeft($i, 4)
  echo ""
  
  # Print separator line
  stdout.write(padLeft("-", 3) & "|")
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Print each row
  for i in 1..size:
    stdout.write padLeft($i, 3) & "|"
    for j in 1..size:
      stdout.write padLeft($(i * j), 4)
    echo ""

# Example usage
printMultiplicationTable()