proc multiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      let result = i * j
      echo i, " * ", j, " = ", result

multiplicationTable()