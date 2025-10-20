// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3 is moved into the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait
    println!("\nBefore function call, x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call, x = {}", x); // This works fine!
    
    // Example 3: Returning ownership
    println!("\n3. Returning ownership:");
    let s4 = String::from("hello");
    println!("Original string: {}", s4);
    let s5 = take_and_return_ownership(s4); // s4 is moved to function, then returned
    println!("Returned string: {}", s5);
    
    // Example 4: Borrowing
    println!("\n4. Borrowing (references):");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n5. Mutable borrowing:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After mutation: {}", s7);
    
    // Example 6: Preventing multiple mutable references
    println!("\n6. Preventing multiple mutable references:");
    let mut s8 = String::from("Multiple");
    let r1 = &mut s8;
    // let r2 = &mut s8; // This would cause a compile error!
    println!("First mutable reference: {}", r1);
    // r1 is no longer used after this point, so we can create another
    let r2 = &mut s8;
    println!("Second mutable reference: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("String received in function: {}", some_string);
    // some_string goes out of scope here, but it was moved from main, so nothing special happens
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Integer received in function: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(a_string: String) -> String {
    println!("Received string in function: {}", a_string);
    a_string // Return ownership to the caller
}

// Function that borrows a reference to a String (immutable)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to the String, so no ownership is transferred
}

// Function that takes a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", World!"); // Modify the original string through the reference
}