// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);

    let s2 = s1; // Ownership of the string data is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving: s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Ownership Transfer to Functions:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);
    
    take_ownership(s3); // Ownership of s3 is moved to the function
    // println!("After function call: s3 = {}", s3); // This would cause a compile error!
    println!("After function call: s3 is no longer valid\n");

    // Example 3: Function returning ownership
    println!("3. Functions Returning Ownership:");
    let s4 = String::from("Rust");
    println!("Before function call: s4 = {}", s4);
    
    let s5 = give_ownership(s4); // Ownership is moved to the function and then back
    println!("After function call: s5 = {}", s5);
    println!("s4 is no longer valid\n");

    // Example 4: Borrowing (using references)
    println!("4. Borrowing (References):");
    let s6 = String::from("borrowing");
    println!("Original string: s6 = {}", s6);
    
    let len = calculate_length(&s6); // Pass a reference, not ownership
    println!("Length of '{}' is: {}", s6, len); // s6 is still valid here
    println!("s6 is still valid after borrowing\n");

    // Example 5: Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: s7 = {}", s7);
    
    change_string(&mut s7); // Pass a mutable reference
    println!("After mutation: s7 = {}", s7);
    println!();

    // Example 6: Demonstrating the borrowing rules
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("rules");
    let r1 = &s8; // immutable reference
    let r2 = &s8; // another immutable reference
    println!("r1 and r2 are valid: {}, {}", r1, r2);

    // let r3 = &mut s8; // This would cause a compile error!
    // println!("{}, {}, {}", r1, r2, r3);

    let r3 = &mut s8; // This is OK since r1 and r2 are no longer used
    println!("r3 (mutable) is valid: {}", r3);
    println!();

    println!("=== End of Ownership Demonstration ===");
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Inside take_ownership function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership of a string
fn give_ownership(mut some_string: String) -> String {
    some_string.push_str(" is awesome!");
    some_string // Return ownership of the string
}

// Function that borrows a string (takes a reference)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
}

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");
}