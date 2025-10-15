<?php
// PHP script to handle form processing
// This script processes form data, validates it, and saves to a file

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data to file
    if (empty($errors)) {
        // Generate a random filename
        $random_filename = 'form_data_' . uniqid() . '.txt';
        $file_path = $random_filename;
        
        // Prepare data to save
        $data_to_save = "Form Submission Data\n";
        $data_to_save .= "------------------\n";
        $data_to_save .= "Name: " . $name . "\n";
        $data_to_save .= "Email: " . $email . "\n";
        $data_to_save .= "Message: " . $message . "\n";
        $data_to_save .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data_to_save .= "------------------\n\n";
        
        // Save to file
        if (file_put_contents($file_path, $data_to_save, FILE_APPEND | LOCK_EX)) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Data saved to file: <strong>" . $random_filename . "</strong></p>";
            echo "<p><a href='form.html'>Submit another form</a></p>";
        } else {
            echo "<h2>Error saving data!</h2>";
            echo "<p>There was an error saving your form data.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Please fix the following errors:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='form.html'>Go back to form</a></p>";
    }
} else {
    // If accessed directly without POST, redirect to form or show error
    echo "<h2>Access denied!</h2>";
    echo "<p>This script can only be accessed through the form.</p>";
    echo "<p><a href='form.html'>Go to form</a></p>";
}
?>