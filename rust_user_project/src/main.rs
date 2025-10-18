use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use serde_json;

#[derive(Serialize, Deserialize, Debug)]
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

    // Генерируем случайное имя файла
    let random_suffix = generate_random_string(8);
    let filename = format!("user_data_{}.json", random_suffix);

    // Сохраняем структуру в файл в формате JSON
    let file = File::create(&filename)?;
    serde_json::to_writer_pretty(file, &user)?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}

// Функция для генерации случайной строки
fn generate_random_string(len: usize) -> String {
    use rand::Rng;
    const CHARSET: &[u8] = b"abcdefghijklmnopqrstuvwxyz0123456789";
    let mut rng = rand::thread_rng();

    (0..len)
        .map(|_| {
            let idx = rng.gen_range(0..CHARSET.len());
            CHARSET[idx] as char
        })
        .collect()
}
