open System
open System.IO

// Function to process a list of numbers (example: calculate sum, average, and find max/min)
let processNumbers numbers =
    if List.isEmpty numbers then
        (0.0, 0.0, 0, 0) // Default values for empty list
    else
        let sum = numbers |> List.sum |> float
        let avg = sum / (float numbers.Length)
        let max = numbers |> List.max
        let min = numbers |> List.min
        (sum, avg, max, min)

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Main program
let main() =
    // Example list of numbers to process
    let numbers = [1; 5; 3; 9; 2; 8; 4; 7; 6; 10; -3; 15; 12]
    
    printfn "Original list of numbers: %A" numbers
    
    // Process the numbers
    let (sum, avg, max, min) = processNumbers numbers
    
    printfn "Sum: %.2f" sum
    printfn "Average: %.2f" avg
    printfn "Maximum: %d" max
    printfn "Minimum: %d" min
    
    // Format the results
    let results = sprintf "Numbers: %A\nSum: %.2f\nAverage: %.2f\nMaximum: %d\nMinimum: %d" numbers sum avg max min
    
    // Generate a random filename
    let fileName = generateRandomFileName ".txt"
    
    // Save results to the file
    File.WriteAllText(fileName, results)
    printfn "\nResults saved to file: %s" fileName

// Execute the main function
main()