// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error because s1 is no longer valid
    
    println!("s2 = {}", s2);
    
    // Example 2: Cloning to avoid ownership transfer
    println!("\n=== Example 2: Cloning to avoid ownership transfer ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // Creates a deep copy, both s3 and s4 are valid
    
    println!("s3 = {}, s4 = {}", s3, s4);
    
    // Example 3: Ownership in functions
    println!("\n=== Example 3: Ownership in Functions ===");
    let s5 = String::from("hello world");
    let len = calculate_length(s5); // s5 is moved to the function
    // println!("{}", s5); // This would cause a compile error
    
    println!("Length is: {}", len);
    
    // Example 4: Borrowing (using references)
    println!("\n=== Example 4: Borrowing with References ===");
    let s6 = String::from("rust programming");
    let len2 = calculate_length_with_reference(&s6); // s6 is borrowed, not moved
    
    println!("String: {}, Length: {}", s6, len2); // s6 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After modification: {}", s7);
    
    // Example 6: Multiple immutable references or one mutable reference
    println!("\n=== Example 6: Borrowing Rules ===");
    let s8 = String::from("multiple");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // But we can't have a mutable reference while immutable ones exist
    // let r3 = &mut s8; // This would cause a compile error
    
    // After the immutable references go out of scope, we can create a mutable one
    {
        let r1 = &s8;
        let r2 = &s8;
        println!("Inside scope - r1: {}, r2: {}", r1, r2);
    } // r1 and r2 go out of scope here
    
    let r3 = &mut s8; // Now this is allowed
    println!("r3 (mutable): {}", r3);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that takes a reference to a String (borrowing)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
    // s is a reference, so nothing is dropped when this function ends
}

// Function that takes a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
    // The original string is modified through the mutable reference
}