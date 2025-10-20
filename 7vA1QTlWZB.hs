-- Function to merge two lists in Haskell
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Alternative implementation with explicit recursion
mergeListsRec :: [a] -> [a] -> [a]
mergeListsRec [] ys = ys
mergeListsRec (x:xs) ys = x : mergeListsRec xs ys

-- Example usage:
-- mergeLists [1,2,3] [4,5,6] returns [1,2,3,4,5,6]
-- mergeLists "hello" "world" returns "helloworld"