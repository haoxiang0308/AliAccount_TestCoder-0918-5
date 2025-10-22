// Rust Ownership Concepts Demonstration

fn main() {
    println!("=== Rust Ownership Concepts Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    let s2 = s1; // Ownership of s1 is moved to s2
    // println!("s1: {}", s1); // This would cause a compile error: value borrowed here after move
    println!("s2: {}", s2);
    println!("Ownership of 'hello' was moved from s1 to s2\n");

    // 2. Function ownership transfer
    println!("2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("Before function call - s3: {}", s3);
    
    take_ownership(s3); // s3's value is moved to the function
    // println!("After function call - s3: {}", s3); // This would cause a compile error
    
    let x = 5; // Integer values are copied (not moved), as they implement Copy trait
    println!("Before function call - x: {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call - x: {} (still available)\n", x);

    // 3. Function returning ownership
    println!("3. Function returning ownership:");
    let s4 = String::from("hello");
    println!("Original string: {}", s4);
    
    let s5 = takes_and_gives_back(s4); // s4 is moved to function, function returns ownership to s5
    println!("After function call: {}", s5);
    println!("Original s4 is no longer valid\n");

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("Rust programming");
    let len = calculate_length(&s6); // Pass reference, not ownership
    println!("The length of '{}' is {}.\n", s6, len); // s6 is still valid

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After mutation: {}\n", s7);

    // 6. Multiple immutable references OR one mutable reference (but not both)
    println!("6. Borrowing rules:");
    let mut s8 = String::from("Multiple");
    
    {
        let r1 = &s8; // immutable reference
        let r2 = &s8; // another immutable reference
        println!("r1: {}, r2: {} (Multiple immutable references allowed)", r1, r2);
    } // r1 and r2 go out of scope
    
    let r3 = &mut s8; // mutable reference
    println!("r3: {} (Mutable reference allowed when no immutable references exist)", r3);
    // println!("Can't use s8 here while r3 is in scope");
    
    *r3 = String::from("Modified");
    println!("After modification through mutable reference: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Owned string value: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Copied integer value: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // return ownership to caller
}

// Function that takes a reference (borrows) instead of taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to the String, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership of the underlying value, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", World!"); // Modify the original string through the mutable reference
}