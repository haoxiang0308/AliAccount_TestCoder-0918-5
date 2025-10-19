// F# program to process a list of numbers with various operations
open System

// Define a type for our processing results
type NumberProcessingResult = {
    OriginalList: int list
    EvenNumbers: int list
    OddNumbers: int list
    Sum: int
    Product: int64  // Using int64 to handle larger products
    Max: int option
    Min: int option
    Average: float option
    Count: int
}

// Function to calculate product of numbers in a list
let productNumbers numbers =
    numbers |> List.fold (fun acc x -> acc * (int64 x)) 1L

// Function to filter odd numbers from a list
let filterOddNumbers numbers =
    numbers |> List.filter (fun x -> x % 2 <> 0)

// Main processing function that returns a record with all results
let processNumberList numbers =
    {
        OriginalList = numbers
        EvenNumbers = numbers |> List.filter (fun x -> x % 2 = 0)
        OddNumbers = numbers |> List.filter (fun x -> x % 2 <> 0)
        Sum = numbers |> List.sum
        Product = productNumbers numbers
        Max = if List.isEmpty numbers then None else Some (List.max numbers)
        Min = if List.isEmpty numbers then None else Some (List.min numbers)
        Average = if List.isEmpty numbers then None else Some (List.average (List.map float numbers))
        Count = List.length numbers
    }

// Function to print the processing results
let printResults result =
    printfn "Original List: %A" result.OriginalList
    printfn "Count: %d" result.Count
    printfn "Even Numbers: %A" result.EvenNumbers
    printfn "Odd Numbers: %A" result.OddNumbers
    printfn "Sum: %d" result.Sum
    printfn "Product: %dL" result.Product
    printfn "Maximum: %A" result.Max
    printfn "Minimum: %A" result.Min
    printfn "Average: %A" result.Average
    printfn "---"

// Example 1: Process a list of positive integers
let positiveNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
printfn "Processing positive numbers:"
let result1 = processNumberList positiveNumbers
printResults result1

// Example 2: Process a mixed list with larger numbers
let mixedNumbers = [15; 22; 8; 41; 64; 3; 99; 100]
printfn "Processing mixed numbers:"
let result2 = processNumberList mixedNumbers
printResults result2

// Example 3: Process a list with negative numbers
let withNegatives = [-5; -2; 0; 3; 7; -10; 15]
printfn "Processing numbers with negatives:"
let result3 = processNumberList withNegatives
printResults result3

// Example 4: Demonstrate processing an empty list
let emptyList = []
printfn "Processing empty list:"
let result4 = processNumberList emptyList
printResults result4

// Additional utility: Function to generate a list of squares
let getSquares lst = lst |> List.map (fun x -> x * x)

// Additional utility: Function to find numbers greater than a threshold
let numbersAboveThreshold threshold lst = lst |> List.filter (fun x -> x > threshold)

printfn "Squares of first 10 numbers: %A" (getSquares [1..10])
printfn "Numbers above 50 in mixed list: %A" (numbersAboveThreshold 50 mixedNumbers)