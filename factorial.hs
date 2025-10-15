-- Function to compute the factorial of a number
factorial :: Integer -> Integer
factorial n
  | n < 0     = error "Factorial is not defined for negative numbers"
  | n == 0    = 1
  | otherwise = n * factorial (n - 1)

-- Alternative implementation using fold
factorial' :: Integer -> Integer
factorial' n
  | n < 0     = error "Factorial is not defined for negative numbers"
  | otherwise = foldl (*) 1 [1..n]

-- Example usage
main :: IO ()
main = do
  print $ factorial 5   -- Output: 120
  print $ factorial 0   -- Output: 1
  print $ factorial 10  -- Output: 3628800