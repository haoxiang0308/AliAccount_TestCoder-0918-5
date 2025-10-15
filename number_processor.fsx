open System
open System.IO
open System.Text

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let evenCount = numbers |> List.filter (fun x -> x % 2 = 0) |> List.length
    let oddCount = numbers |> List.length - evenCount
    
    sprintf """Numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Even Count: %d
Odd Count: %d""" numbers sum average max min evenCount oddCount

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]
let processedResult = processNumbers numbers

// Generate a random filename with .txt extension
let fileName = generateRandomFileName ".txt"

// Write the processed result to the file
File.WriteAllText(fileName, processedResult, Encoding.UTF8)

printfn "Processed numbers: %s" processedResult
printfn "Results saved to: %s" fileName