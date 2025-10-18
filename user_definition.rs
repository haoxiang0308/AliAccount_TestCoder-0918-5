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