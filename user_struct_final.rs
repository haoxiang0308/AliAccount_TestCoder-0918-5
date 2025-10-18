use std::fs::File;
use std::io::Write;

// Структура пользователя с полями имя и возраст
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

    // Генерируем "случайное" имя файла, используя текущее время
    use std::time::{SystemTime, UNIX_EPOCH};
    let duration = SystemTime::now().duration_since(UNIX_EPOCH).unwrap();
    let timestamp = duration.as_nanos();
    let filename = format!("user_struct_{}.txt", timestamp % 100000000); // Ограничиваем длину числа

    // Сохраняем данные пользователя в файл
    let mut file = File::create(&filename)?;
    writeln!(file, "User {{")?;
    writeln!(file, "  name: \"{}\",", user.name)?;
    writeln!(file, "  age: {},", user.age)?;
    writeln!(file, "}}")?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}