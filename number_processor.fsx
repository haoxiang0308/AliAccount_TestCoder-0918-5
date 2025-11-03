open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = 
        if List.length numbers > 0 then 
            float (List.sum numbers) / float (List.length numbers)
        else 
            0.0
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    sprintf """Original numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared values: %A""" numbers sum average max min squared

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

// Sample list of numbers to process
let numbers = [1; 5; 3; 9; 2; 8; 4; 7; 6]

// Process the numbers
let result = processNumbers numbers

// Write the result to the file
File.WriteAllText(randomFileName, result)

printfn "Processing complete. Results saved to %s" randomFileName
printfn "%s" result