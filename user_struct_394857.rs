// Структура пользователя с полями имени и возраста
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Вывод информации о пользователе
    println!("Имя: {}, Возраст: {}", user.name, user.age);

    // Сохранение в файл (для демонстрации)
    use std::fs::File;
    use std::io::Write;

    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}, Возраст: {}", user.name, user.age).expect("Не удалось записать в файл");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User {
            name: String::from("Тест"),
            age: 25,
        };
        assert_eq!(user.name, "Тест");
        assert_eq!(user.age, 25);
    }
}