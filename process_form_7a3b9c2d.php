<?php
// Обработка формы и сохранение данных

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = isset($_POST['name']) ? htmlspecialchars(trim($_POST['name'])) : '';
    $email = isset($_POST['email']) ? filter_var($_POST['email'], FILTER_SANITIZE_EMAIL) : '';
    $message = isset($_POST['message']) ? htmlspecialchars(trim($_POST['message'])) : '';
    
    // Валидация данных
    if (empty($name) || empty($email) || empty($message)) {
        echo "Ошибка: все поля обязательны для заполнения.";
        exit;
    }
    
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        echo "Ошибка: некорректный email.";
        exit;
    }
    
    // Формируем данные для записи
    $data = "Дата: " . date('Y-m-d H:i:s') . "\n";
    $data .= "Имя: " . $name . "\n";
    $data .= "Email: " . $email . "\n";
    $data .= "Сообщение: " . $message . "\n";
    $data .= str_repeat('-', 50) . "\n\n";
    
    // Сохраняем в файл с случайным именем
    $filename = '/tmp/form_data_' . bin2hex(random_bytes(8)) . '.txt';
    
    if (file_put_contents($filename, $data, FILE_APPEND)) {
        echo "Данные успешно сохранены в файл: " . basename($filename);
    } else {
        echo "Ошибка при сохранении данных.";
    }
} else {
    // Форма для отправки
    ?>
    <!DOCTYPE html>
    <html lang="ru">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Обработка формы</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            label { display: block; margin-top: 10px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; margin-top: 5px; box-sizing: border-box; }
            button { margin-top: 15px; padding: 10px 20px; background-color: #4CAF50; color: white; border: none; cursor: pointer; }
            button:hover { background-color: #45a049; }
            .result { margin-top: 20px; padding: 10px; background-color: #f9f9f9; border: 1px solid #ddd; }
        </style>
    </head>
    <body>
        <h2>Форма обратной связи</h2>
        <form method="POST" action="">
            <label for="name">Имя:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Сообщение:</label>
            <textarea id="message" name="message" rows="5" required></textarea>
            
            <button type="submit">Отправить</button>
        </form>
        
        <?php
        if ($_SERVER['REQUEST_METHOD'] === 'POST' && !empty($name)) {
            echo '<div class="result">';
            echo "Данные получены от: " . htmlspecialchars($name);
            echo '</div>';
        }
        ?>
    </body>
    </html>
    <?php
}
?>