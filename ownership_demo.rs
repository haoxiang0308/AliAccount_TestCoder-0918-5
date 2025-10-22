// Rust Ownership Demonstration

fn main() {
    // 1. Basic ownership: variable owns the data
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. Moving ownership - when we pass s1 to a function or assign it to another variable,
    // the ownership is transferred (moved), and s1 is no longer valid
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // 3. Function that takes ownership
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile-time error!
    
    // 4. Function that returns ownership
    let s4 = gives_ownership(); // Function returns ownership
    println!("s4 (from function): {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // Takes and returns ownership
    println!("s6 (returned): {}", s6);
    
    // 5. Borrowing - using references to access data without taking ownership
    let s7 = String::from("borrowing example");
    let len = calculate_length(&s7); // Pass a reference, not ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // 6. Mutable borrowing
    let mut s8 = String::from("hello");
    println!("Before mutation: {}", s8);
    change_string(&mut s8); // Pass a mutable reference
    println!("After mutation: {}", s8);
    
    // 7. Multiple immutable references OR one mutable reference (but not both)
    let mut s9 = String::from("multiple refs");
    let r1 = &s9; // immutable reference
    let r2 = &s9; // another immutable reference
    println!("r1: {}, r2: {}", r1, r2); // Both valid
    
    let r3 = &mut s9; // mutable reference - this is fine since r1 and r2 are out of scope
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here, and the memory is freed
}

// Function that returns ownership of a String
fn gives_ownership() -> String {
    let some_string = String::from("from function");
    some_string // Return ownership to the caller
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that mutably borrows a reference to modify the String
fn change_string(s: &mut String) {
    s.push_str(", modified!"); // Append to the string through the mutable reference
}