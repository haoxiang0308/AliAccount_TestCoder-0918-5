<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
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

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Loop through all POST data and sanitize it
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Example: Save form data to a file (in a real application, you might save to database)
    $logFile = 'form_submissions.log';
    $timestamp = date('Y-m-d H:i:s');
    $entry = "[$timestamp] Form submission: " . json_encode($formData) . "\n";
    file_put_contents($logFile, $entry, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename for this script
    $randomFilename = generateRandomFilename();
    
    // Copy this script to a file with the random name
    if (copy(__FILE__, $randomFilename)) {
        echo "<h2>Form processed successfully!</h2>";
        echo "<p>Your form data has been received and processed.</p>";
        echo "<p>This script has been saved with a random name: <strong>$randomFilename</strong></p>";
        echo "<p>Submitted data: <pre>" . print_r($formData, true) . "</pre></p>";
    } else {
        echo "<h2>Error!</h2>";
        echo "<p>There was an error saving the script with a random name.</p>";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; }
            input, textarea, select { width: 300px; padding: 8px; }
            button { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
            button:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Form Processing Example</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5"></textarea>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <select id="subject" name="subject">
                    <option value="general">General Inquiry</option>
                    <option value="support">Support</option>
                    <option value="feedback">Feedback</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>
    <?php
}
?>