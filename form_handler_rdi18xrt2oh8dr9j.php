<?php
/**
 * PHP script to handle form processing
 * This script processes form data and performs validation
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';

    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = 'Name is required.';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format.';
    }
    
    if (empty($message)) {
        $errors[] = 'Message is required.';
    }

    // If no errors, process the data
    if (empty($errors)) {
        // In a real application, you would save to database, send email, etc.
        $timestamp = date('Y-m-d H:i:s');
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => $timestamp
        ];

        // Log the form submission (in a real app, use a proper logging mechanism)
        $logEntry = "Form submission at {$timestamp}: Name: {$name}, Email: {$email}\n";
        file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);

        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
                .error { color: red; }
                .back-link { margin-top: 20px; }
            </style>
        </head>
        <body>
            <h1>Form Submission Successful</h1>
            <p class='success'>Thank you, {$name}! Your message has been received.</p>
            <div class='back-link'>
                <a href='javascript:history.back()'>Go back to form</a>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
                .error { color: red; }
                .back-link { margin-top: 20px; }
            </style>
        </head>
        <body>
            <h1>Form Submission Errors</h1>
            <ul>";
        foreach ($errors as $error) {
            echo "<li class='error'>" . htmlspecialchars($error) . "</li>";
        }
        echo "    </ul>
            <div class='back-link'>
                <a href='javascript:history.back()'>Go back to form</a>
            </div>
        </body>
        </html>";
    }
} else {
    // If not a POST request, show a simple form for testing
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; }
            input, textarea { width: 300px; padding: 8px; }
            textarea { height: 100px; }
            .submit-btn { padding: 10px 20px; }
        </style>
    </head>
    <body>
        <h1>Test Form</h1>
        <form method='post' action=''>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' required></textarea>
            </div>
            <div class='form-group'>
                <button type='submit' class='submit-btn'>Submit</button>
            </div>
        </form>
    </body>
    </html>";
}
?>