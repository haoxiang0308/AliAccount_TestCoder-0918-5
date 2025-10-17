// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. Ownership can be transferred between variables
// 4. Borrowing allows references to values without taking ownership

fn main() {
    // 1. Basic ownership - variable owns the value
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. Ownership transfer (move) - s1 is no longer valid after this
    let s2 = s1;  // s1 is moved to s2, s1 is no longer accessible
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. Demonstrating ownership with functions
    let s3 = String::from("world");
    take_ownership(s3);  // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;  // Integer values implement Copy trait, so they're copied, not moved
    make_copy(x);  // x is still valid after this call
    println!("x after make_copy: {}", x);

    // 4. Returning ownership
    let s4 = String::from("rust");
    let s5 = give_ownership(s4);  // s4 is moved to s5
    println!("s5: {}", s5);
    // println!("s4: {}", s4); // This would cause a compile error!

    // 5. Borrowing - creating references without transferring ownership
    let s6 = String::from("borrowing");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid here

    // 6. Mutable borrowing
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After change: {}", s7);

    // 7. Demonstrating borrowing rules - cannot have both mutable and immutable references
    let mut s8 = String::from("hello");
    let r1 = &s8; // immutable reference
    let r2 = &s8; // immutable reference
    println!("{} and {}", r1, r2); // This is fine - multiple immutable refs are allowed

    let r3 = &mut s8; // mutable reference
    // println!("{}, {} and {}", r1, r2, r3); // This would cause a compile error!
    println!("Mutable reference: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string in take_ownership: {}", some_string);
    // some_string goes out of scope here and `drop` is called
    // The memory is freed
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("The integer in make_copy: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that returns ownership of a String
fn give_ownership(some_string: String) -> String {
    // some_string is returned and moves to the calling function
    some_string
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!"); // push_str() appends a literal to a String
}