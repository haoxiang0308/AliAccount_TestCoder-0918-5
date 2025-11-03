// F# Option Type Example
// Using Option to handle potential null values safely

// Function that might return a value or nothing
let divide x y =
    if y <> 0 then
        Some (x / y)
    else
        None

// Using Option to represent a value that might not exist
let safeParseInt (str: string) =
    match System.Int32.TryParse(str) with
    | (true, value) -> Some value
    | (false, _) -> None

// Example with a person record that might have optional fields
type Person = {
    Name: string
    Age: int
    Email: string option  // This field can be None
}

let createPerson name age email =
    { Name = name; Age = age; Email = email }

// Pattern matching with Option values
let printPerson person =
    printfn "Name: %s" person.Name
    printfn "Age: %d" person.Age
    match person.Email with
    | Some email -> printfn "Email: %s" email
    | None -> printfn "Email: Not provided"

// Main examples
let examples() =
    // Example 1: Safe division
    printfn "=== Safe Division Example ==="
    match divide 10 2 with
    | Some result -> printfn "10 / 2 = %d" result
    | None -> printfn "Cannot divide by zero"
    
    match divide 10 0 with
    | Some result -> printfn "10 / 0 = %d" result
    | None -> printfn "Cannot divide by zero"
    
    // Example 2: Safe parsing
    printfn "\n=== Safe Parsing Example ==="
    match safeParseInt "42" with
    | Some value -> printfn "Parsed value: %d" value
    | None -> printfn "Could not parse '42'"
    
    match safeParseInt "abc" with
    | Some value -> printfn "Parsed value: %d" value
    | None -> printfn "Could not parse 'abc'"
    
    // Example 3: Person with optional email
    printfn "\n=== Person Example ==="
    let person1 = createPerson "Alice" 30 (Some "alice@example.com")
    let person2 = createPerson "Bob" 25 None
    
    printPerson person1
    printfn "---"
    printPerson person2

// Run the examples
examples()