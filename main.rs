use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Debug, Clone, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let user = User {
        name: "John Doe".to_string(),
        age: 30,
    };

    // Generate a random filename
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());
    
    // Serialize the user to JSON
    let json_data = serde_json::to_string(&user)?;
    
    // Write the JSON data to the file
    let mut file = File::create(&random_filename)?;
    file.write_all(json_data.as_bytes())?;
    
    println!("Created user: {:?}", user);
    println!("Saved user data to file: {}", random_filename);
    
    Ok(())
}