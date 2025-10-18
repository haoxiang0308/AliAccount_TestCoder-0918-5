use std::fs::File;
use std::io::Write;
use rand::Rng;

// Простая структура для пользователя без использования serde, чтобы избежать внешних зависимостей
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

    // Генерируем случайное имя файла
    let random_suffix = generate_random_string(8);
    let filename = format!("user_data_{}.txt", random_suffix);

    // Сохраняем данные пользователя в файл в текстовом формате
    let mut file = File::create(&filename)?;
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}

// Функция для генерации случайной строки
fn generate_random_string(len: usize) -> String {
    const CHARSET: &[u8] = b"abcdefghijklmnopqrstuvwxyz0123456789";
    let mut rng = rand::thread_rng();

    (0..len)
        .map(|_| {
            let idx = rng.gen_range(0..CHARSET.len());
            CHARSET[idx] as char
        })
        .collect()
}