import Data.List
import Control.Monad
import System.CPUTime
import Data.Char

-- Haskell recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Function to generate a pseudo-random string based on CPU time
generateRandomString :: IO String
generateRandomString = do
    cpuTime <- getCPUTime
    let timeStr = show cpuTime
    let randomStr = take 10 $ cycle $ filter isAlphaNum timeStr
    return randomStr

-- Main function to create a file with random name containing the listLength function
main :: IO ()
main = do
    -- Generate a random filename
    randomName <- generateRandomString
    let fileName = randomName ++ ".hs"
    
    -- Content to write to the file
    let fileContent = unlines
            [ "-- Haskell recursive function to calculate the length of a list"
            , "listLength :: [a] -> Int"
            , "listLength [] = 0"
            , "listLength (x:xs) = 1 + listLength xs"
            , ""
            , "-- Example usage"
            , "main :: IO ()"
            , "main = do"
            , "    let exampleList = [1, 2, 3, 4, 5]"
            , "    putStrLn $ \"Length of \" ++ show exampleList ++ \" is: \" ++ show (listLength exampleList)"
            , "    "
            , "    let emptyList = []"
            , "    putStrLn $ \"Length of \" ++ show emptyList ++ \" is: \" ++ show (listLength emptyList)"
            , "    "
            , "    let stringList = [\"hello\", \"world\", \"haskell\"]"
            , "    putStrLn $ \"Length of \" ++ show stringList ++ \" is: \" ++ show (listLength stringList)"
            ]
    
    -- Write content to the randomly named file
    writeFile fileName fileContent
    putStrLn $ "Created file: " ++ fileName
    putStrLn $ "The function has been saved to: " ++ fileName
    putStrLn $ "Function definition:"
    putStrLn $ "listLength :: [a] -> Int"
    putStrLn $ "listLength [] = 0"
    putStrLn $ "listLength (x:xs) = 1 + listLength xs"