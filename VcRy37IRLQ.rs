// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 在这里离开作用域，内存被释放
    } // s 超出作用域，自动调用 drop

    // 2. 移动语义 (Move)
    println!("\n=== 移动语义示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的值被移动到 s2，s1 不再有效
        // println!("{}", s1); // 这行如果取消注释会报错，因为 s1 已经被移动
        println!("s2 = {}", s2);
    }

    // 3. 克隆 (Clone)
    println!("\n=== 克隆示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建深拷贝
        println!("s1 = {}, s2 = {}", s1, s2); // 两个变量都有效
    }

    // 4. 函数中的所有权转移
    println!("\n=== 函数所有权转移示例 ===");
    {
        let s = String::from("hello");
        let len = calculate_length(s); // s 被移动到函数中
        // println!("{}", s); // 这里会报错，因为 s 已经被移动
        println!("Length = {}", len);
    }

    // 5. 引用和借用
    println!("\n=== 引用和借用示例 ===");
    {
        let s = String::from("hello");
        let len = calculate_length_with_ref(&s); // 传递引用，不转移所有权
        println!("s = {}, Length = {}", s, len); // s 仍然有效
    }

    // 6. 可变引用
    println!("\n=== 可变引用示例 ===");
    {
        let mut s = String::from("hello");
        println!("Before change: {}", s);
        change_string(&mut s); // 传递可变引用
        println!("After change: {}", s);
    }

    // 7. 悬垂引用示例 (注释掉，因为这会导致编译错误)
    println!("\n=== 悬垂引用 (编译错误示例) ===");
    // let reference_to_nothing = dangle(); // 这会导致编译错误
    let reference_to_something = no_dangle();
    println!("Returned string: {}", reference_to_something);
}

// 函数获取所有权
fn calculate_length(s: String) -> usize {
    s.len()
    // s 在这里离开作用域，被丢弃
}

// 函数使用引用，不获取所有权
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()
    // 这里没有调用 drop，因为函数没有获取所有权
}

// 修改通过可变引用传入的字符串
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// 悬垂引用示例 (会导致编译错误)
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 尝试返回指向 s 的引用，但 s 会在函数结束时离开作用域
// }

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权
}