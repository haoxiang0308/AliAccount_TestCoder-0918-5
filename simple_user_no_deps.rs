use std::fs::File;
use std::io::Write;

// Простая структура для пользователя без использования внешних зависимостей
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем "случайное" имя файла с использованием простого подхода
    // Используем текущее время в наносекундах для генерации уникального суффикса
    use std::time::{SystemTime, UNIX_EPOCH};
    let duration = SystemTime::now().duration_since(UNIX_EPOCH).unwrap();
    let timestamp = duration.as_nanos();
    let filename = format!("user_data_{}.txt", timestamp % 100000000); // Ограничиваем длину числа

    // Сохраняем данные пользователя в файл в текстовом формате
    let mut file = File::create(&filename)?;
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}