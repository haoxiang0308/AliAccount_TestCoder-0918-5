// F# program to process a list of numbers
open System

// Function to filter even numbers from a list
let filterEvenNumbers numbers =
    numbers |> List.filter (fun x -> x % 2 = 0)

// Function to calculate sum of numbers in a list
let sumNumbers numbers =
    numbers |> List.sum

// Function to find the maximum number in a list
let maxNumber numbers =
    match numbers with
    | [] -> None
    | _ -> Some (List.max numbers)

// Function to find the minimum number in a list
let minNumber numbers =
    match numbers with
    | [] -> None
    | _ -> Some (List.min numbers)

// Function to calculate average of numbers in a list
let averageNumbers numbers =
    match numbers with
    | [] -> None
    | _ -> Some (List.average numbers)

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Even numbers: %A" (filterEvenNumbers numbers)
    printfn "Sum: %d" (sumNumbers numbers)
    printfn "Maximum: %A" (maxNumber numbers)
    printfn "Minimum: %A" (minNumber numbers)
    printfn "Average: %A" (averageNumbers numbers)
    
    // Return processed data as a tuple
    (filterEvenNumbers numbers, sumNumbers numbers, maxNumber numbers, minNumber numbers, averageNumbers numbers)

// Example usage
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]
let result = processNumbers sampleNumbers

// Additional processing: square each number
let squaredNumbers = sampleNumbers |> List.map (fun x -> x * x)
printfn "Squared numbers: %A" squaredNumbers

// Process a different list of numbers
let anotherList = [11; 22; 33; 44; 55; 66]
printfn "\nProcessing another list: %A" anotherList
let _ = processNumbers anotherList