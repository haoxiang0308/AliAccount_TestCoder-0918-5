use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

#[derive(Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let now = SystemTime::now().duration_since(UNIX_EPOCH)?;
    let filename = format!("user_data_{}.toml", now.as_secs());

    // Сериализуем структуру в TOML формат
    let toml_data = toml::to_string(&user)?;

    // Записываем данные в файл
    let mut file = File::create(&filename)?;
    file.write_all(toml_data.as_bytes())?;

    println!("Данные пользователя сохранены в файл: {}", filename);
    Ok(())
}