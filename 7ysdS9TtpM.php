<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
    }
    
    // Example: Save form data to a file
    $timestamp = date('Y-m-d H:i:s');
    $logEntry = "Form submission at {$timestamp}:\n";
    foreach ($formData as $field => $value) {
        $logEntry .= "{$field}: {$value}\n";
    }
    $logEntry .= "\n";
    
    // Save to log file
    file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename for a new file with the form data
    $randomFilename = generateRandomFilename('txt');
    
    // Save the form data to a file with random name
    $fileContent = "Form Data Saved at: {$timestamp}\n";
    $fileContent .= "------------------------\n";
    foreach ($formData as $field => $value) {
        $fileContent .= ucfirst($field) . ": " . $value . "\n";
    }
    
    file_put_contents($randomFilename, $fileContent);
    
    // Response to user
    echo "<h2>Form Submitted Successfully!</h2>";
    echo "<p>Your form data has been saved to file: <strong>{$randomFilename}</strong></p>";
    echo "<p>Data saved:</p><pre>";
    print_r($formData);
    echo "</pre>";
    
} else {
    // Display a simple form for testing
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; }
            form { border: 1px solid #ddd; padding: 20px; border-radius: 5px; }
            label { display: block; margin: 10px 0 5px; }
            input, textarea { width: 100%; padding: 8px; margin-bottom: 10px; }
            input[type="submit"] { background: #007cba; color: white; border: none; cursor: pointer; }
            input[type="submit"]:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Form Processing Example</h1>
        <form method="POST" action="">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="4"></textarea>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    ';
}
?>