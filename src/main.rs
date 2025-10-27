use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Структура пользователя
#[derive(Debug)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    // Метод для сохранения пользователя в файл
    pub fn save_to_random_file(&self) -> std::io::Result<String> {
        // Генерируем случайное имя файла на основе текущего времени
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap();
        let random_filename = format!("user_data_{}.txt", now.as_secs());
        
        let mut file = File::create(&random_filename)?;
        writeln!(file, "Name: {}", self.name)?;
        writeln!(file, "Age: {}", self.age)?;
        
        Ok(random_filename)
    }
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Сохраняем в файл со случайным именем
    match user.save_to_random_file() {
        Ok(filename) => println!("User saved to file: {}", filename),
        Err(e) => eprintln!("Error saving user: {}", e),
    }
}