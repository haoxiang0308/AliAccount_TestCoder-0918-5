fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串，s拥有这个字符串的所有权
    let s = String::from("hello");
    println!("s = {}", s);
    
    // 将s的值移动给s1，此时s不再有效
    let s1 = s;
    // println!("s = {}", s); // 这行会报错，因为s的所有权已经转移
    
    println!("s1 = {}", s1);
    
    // 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    
    let s2 = String::from("world");
    takes_ownership(s2); // s2的所有权被转移给函数
    
    let x = 5;
    makes_copy(x); // x是Copy类型，所以会复制而不是移动
    println!("x is still valid: {}", x); // x仍然有效
    
    // 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    
    let s3 = gives_ownership(); // 函数返回所有权给s3
    println!("s3 = {}", s3);
    
    let s4 = String::from("rust");
    let s5 = takes_and_gives_back(s4); // 传入s4，函数返回所有权给s5
    println!("s5 = {}", s5);
    
    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // 传递s6的引用，不转移所有权
    println!("The length of '{}' is {}.", s6, len); // s6仍然有效
    
    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // 传递可变引用
    println!("After change: {}", s7);
    
    // 悬垂引用示例（注释掉，因为会产生编译错误）
    println!("\n=== 悬垂引用示例（已注释） ===");
    // let reference_to_nothing = dangle(); // 这会产生编译错误
    let reference_to_something = no_dangle();
    println!("Got reference: {}", reference_to_something);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，调用drop方法，内存被释放
}

// 函数进行复制（适用于Copy类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以只是复制，没有内存释放
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权被移动给调用者
}

// 函数接收和返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回传入的字符串的所有权给调用者
}

// 使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用
} // s离开作用域，但不释放内存，因为它不拥有引用的值

// 使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 悬垂引用示例（会产生编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 返回一个引用，但s会在函数结束时离开作用域，导致悬垂引用
// }

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权而不是引用
}