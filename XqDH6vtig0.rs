// Rust Ownership Demonstration
// This code shows the three key rules of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("1. Created s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // Ownership of the string value moves from s1 to s2
    // println!("Trying to access s1: {}", s1); // This would cause a compile error!
    println!("2. s1 moved to s2, so s2 is now: {}", s2);

    // Demonstrating ownership transfer with functions
    let s3 = String::from("world");
    println!("3. Created s3: {}", s3);
    
    // Transfer ownership to function
    let len = calculate_length(s3);
    // s3 is no longer valid here after being moved to the function
    // println!("Trying to access s3: {}", s3); // This would cause a compile error!

    // Rule 3: When the owner goes out of scope, the value will be dropped
    println!("4. Length calculated: {}", len);
    println!("5. s3 went out of scope and was dropped\n");

    // Demonstrating borrowing to avoid taking ownership
    let s4 = String::from("Rust");
    println!("6. Created s4: {}", s4);
    
    // Borrow s4 without taking ownership
    let len2 = calculate_length_with_borrow(&s4);
    println!("7. Length calculated by borrowing: {}", len2);
    println!("8. s4 still valid after borrowing: {}", s4); // This works because we borrowed, not moved

    // Demonstrating mutable borrowing
    let mut s5 = String::from("Hello");
    println!("\n9. Created mutable s5: {}", s5);
    
    change_string(&mut s5);
    println!("10. After mutation: {}", s5);

    // Demonstrating scope and dropping
    {
        let s6 = String::from("temporary");
        println!("11. Created s6 in inner scope: {}", s6);
    } // s6 goes out of scope here and is dropped

    println!("12. s6 is no longer accessible outside its scope");
}

// Function that takes ownership of a string
fn calculate_length(s: String) -> usize {
    println!("   Inside calculate_length - received ownership of: {}", s);
    s.len()
} // s goes out of scope and is dropped here

// Function that borrows a string reference (doesn't take ownership)
fn calculate_length_with_borrow(s: &String) -> usize {
    println!("   Inside calculate_length_with_borrow - borrowed: {}", s);
    s.len()
} // s is not dropped here because we only borrowed it

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", World!");
    println!("   Inside change_string - modified string to: {}", s);
} // s is not dropped here because we only borrowed it