// Rust Ownership Demonstration
// This program demonstrates the core ownership concepts in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. Moving values between variables (not copying)

fn main() {
    // Creating a String - it's allocated on the heap
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Moving s1 to s2 - s1 is no longer valid after this
    // This is a move operation, not a copy
    let s2 = s1;
    
    // The following line would cause a compile-time error:
    // println!("s1: {}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2);
    
    // Demonstrating ownership in functions
    let s3 = String::from("world");
    takes_ownership(s3); // s3's value is moved into the function
    
    // The following line would cause a compile-time error:
    // println!("s3: {}", s3); // Error: value borrowed here after move
    
    // Demonstrating ownership with integers (Copy types)
    let x = 5;
    makes_copy(x); // x is copied (not moved) because integers are Copy types
    println!("x is still valid after function call: {}", x); // This works fine
    
    // Demonstrating borrowing
    let s4 = String::from("hello");
    let len = calculate_length(&s4); // Borrowing s4 without taking ownership
    println!("The length of '{}' is {}.", s4, len); // s4 is still valid here
    
    // Demonstrating mutable borrowing
    let mut s5 = String::from("hello");
    println!("Before change: {}", s5);
    change(&mut s5); // Mutable borrow
    println!("After change: {}", s5);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and 'drop' is called
    // The memory is freed
}

// Function that works with a copy (integers are Copy types)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's a Copy type,
    // nothing special happens
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so it doesn't take ownership
    // The String is not dropped when this function ends
}

// Function that takes a mutable reference
fn change(s: &mut String) {
    s.push_str(", world!"); // Append to the string through the mutable reference
}