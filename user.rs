/// Структура пользователя с полями имя и возраст
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("Создан пользователь: {:?}", user);
}