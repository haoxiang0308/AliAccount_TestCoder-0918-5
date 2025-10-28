<?php
/**
 * Form Processing Script
 * Handles form submission and saves data to a file
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if the form was submitted using POST method
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process each field in the form
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
    }
    
    // Generate a random filename for saving the form data
    $randomFileName = generateRandomFileName('txt');
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Prepare data to save
    $dataToSave = "Form Submission Data\n";
    $dataToSave .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Save form data to the randomly named file
    if (file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Your form data has been saved to the file: <strong>$randomFileName</strong></p>";
        echo "<p>Submission time: " . date('Y-m-d H:i:s') . "</p>";
        
        // Optionally, show the saved data
        echo "<h3>Saved Data:</h3>";
        echo "<pre>" . htmlspecialchars($dataToSave) . "</pre>";
    } else {
        echo "<h2>Error!</h2>";
        echo "<p>There was an error saving your form data.</p>";
    }
} else {
    // Display a sample form if accessed directly
    echo '<!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; box-sizing: border-box; }
            button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method="POST" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <input type="text" id="subject" name="subject" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <div class="form-group">
                <label for="age">Age:</label>
                <select id="age" name="age">
                    <option value="18-25">18-25</option>
                    <option value="26-35">26-35</option>
                    <option value="36-45">36-45</option>
                    <option value="46+">46+</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>';
}
?>