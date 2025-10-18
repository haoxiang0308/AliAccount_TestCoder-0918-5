<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Generate a random filename for our script
$random_filename = 'form_handler_' . bin2hex(random_bytes(8)) . '.php';

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($errors)) {
        // Save form data to a file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to a data file
        $data_file = 'form_data_' . date('Y-m-d') . '.json';
        $existing_data = [];
        
        if (file_exists($data_file)) {
            $existing_data = json_decode(file_get_contents($data_file), true) ?: [];
        }
        
        $existing_data[] = $data;
        file_put_contents($data_file, json_encode($existing_data, JSON_PRETTY_PRINT));
        
        $success_message = 'Form submitted successfully!';
    }
}

// Display the form
function displayForm($errors = [], $success_message = '') {
    echo '<!DOCTYPE html>';
    echo '<html>';
    echo '<head><title>Form Handler</title></head>';
    echo '<body>';
    
    if (!empty($success_message)) {
        echo '<div style="color: green; margin-bottom: 20px;">' . $success_message . '</div>';
    }
    
    if (!empty($errors)) {
        echo '<div style="color: red; margin-bottom: 20px;"><ul>';
        foreach ($errors as $error) {
            echo '<li>' . $error . '</li>';
        }
        echo '</ul></div>';
    }
    
    echo '<form method="post" action="">';
    echo '<div>';
    echo '<label for="name">Name:</label><br>';
    echo '<input type="text" id="name" name="name" value="' . (isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '') . '" required><br>';
    echo '</div>';
    
    echo '<div>';
    echo '<label for="email">Email:</label><br>';
    echo '<input type="email" id="email" name="email" value="' . (isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '') . '" required><br>';
    echo '</div>';
    
    echo '<div>';
    echo '<label for="message">Message:</label><br>';
    echo '<textarea id="message" name="message">' . (isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '') . '</textarea><br>';
    echo '</div>';
    
    echo '<button type="submit">Submit</button>';
    echo '</form>';
    echo '</body>';
    echo '</html>';
}

// Show the form with any errors or success message
displayForm($errors ?? [], $success_message ?? '');
?>