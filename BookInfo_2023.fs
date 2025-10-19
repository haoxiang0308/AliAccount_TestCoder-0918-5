// F# Record Type for Book Information
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    InStock: bool
}

// Example usage
let createBook title author isbn year genre price inStock =
    { Title = title; Author = author; ISBN = isbn; PublicationYear = year; 
      Genre = genre; Price = price; InStock = inStock }

let myBook = createBook "F# for Beginners" "John Doe" "978-0987654321" 2022 "Tutorial" 39.99m true

printfn "Created book: %s by %s" myBook.Title myBook.Author