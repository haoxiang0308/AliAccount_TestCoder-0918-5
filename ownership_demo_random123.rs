// Rust 所有权概念演示

fn main() {
    // 基本所有权演示
    println!("=== 基本所有权演示 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 离开作用域，内存被释放
    } // s 在这里被销毁 (drop)

    // 移动语义演示
    println!("\n=== 移动语义演示 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的值被移动到 s2，s1 不再有效
        // println!("{}", s1); // 这一行会报错，因为 s1 已经被移动
        println!("s2 = {}", s2);
    }

    // 克隆演示
    println!("\n=== 克隆演示 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建深拷贝
        println!("s1 = {}, s2 = {}", s1, s2); // 两者都有效
    }

    // 函数所有权演示
    println!("\n=== 函数所有权演示 ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s 的所有权被转移给函数
        // println!("{}", s); // 这里会报错，因为 s 不再有效

        let x = 5;
        makes_copy(x); // i32 实现了 Copy trait，所以是复制而不是移动
        println!("x is still valid: {}", x); // x 仍然有效
    }

    // 返回值所有权演示
    println!("\n=== 返回值所有权演示 ===");
    {
        let s1 = gives_ownership(); // 函数返回值的所有权被转移给 s1
        let s2 = String::from("hello");
        let s3 = takes_and_gives_back(s2); // s2 的所有权被转移，函数返回值的所有权转移给 s3
        // s2 不再有效，但 s1 和 s3 是有效的
        println!("s1 = {}, s3 = {}", s1, s3);
    }

    // 引用和借用演示
    println!("\n=== 引用和借用演示 ===");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1); // 传递引用，不转移所有权
        println!("The length of '{}' is {}.", s1, len); // s1 仍然有效
    }

    // 可变引用演示
    println!("\n=== 可变引用演示 ===");
    {
        let mut s = String::from("hello");
        println!("Before change: {}", s);
        change(&mut s); // 传递可变引用
        println!("After change: {}", s);
    }

    // 悬垂引用演示
    println!("\n=== 悬垂引用演示（会编译错误，已注释） ===");
    // let reference_to_nothing = dangle(); // 这行会产生编译错误
    let working_reference = no_dangle();
    println!("Got working reference: {}", working_reference);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 函数进行复制（对于实现了 Copy trait 的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为 i32 实现了 Copy，所以只是复制
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权被转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回参数的所有权给调用者
}

// 使用引用（借用）而不是获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问值，不获取所有权
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 演示悬垂引用问题（下面的函数会导致编译错误）
/*
fn dangle() -> &String { // dangle 返回一个字符串引用
    let s = String::from("hello");
    &s // 试图返回 s 的引用，但 s 会在函数结束时离开作用域
} // 因此返回一个悬垂引用，Rust 不允许这样做
*/

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权而不是引用
}