// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример реализации методов для структуры
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    fn display_info(&self) {
        println!("Имя: {}, Возраст: {}", self.name, self.age);
    }
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User::new(String::from("Ivan"), 30);
    
    // Выводим информацию о пользователе
    user.display_info();
}