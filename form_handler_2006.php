<?php
// Form processing script
// This script handles form submission, validates input, and provides appropriate responses

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define an array to store validation errors
$errors = [];
$data = [];

// Process form only if it's a POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process text inputs with validation
    if (isset($_POST['name'])) {
        $name = trim($_POST['name']);
        if (empty($name)) {
            $errors['name'] = 'Name is required';
        } elseif (strlen($name) < 2) {
            $errors['name'] = 'Name must be at least 2 characters long';
        } else {
            $data['name'] = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
        }
    }
    
    if (isset($_POST['email'])) {
        $email = trim($_POST['email']);
        if (empty($email)) {
            $errors['email'] = 'Email is required';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors['email'] = 'Please enter a valid email address';
        } else {
            $data['email'] = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
        }
    }
    
    if (isset($_POST['message'])) {
        $message = trim($_POST['message']);
        if (empty($message)) {
            $errors['message'] = 'Message is required';
        } elseif (strlen($message) < 10) {
            $errors['message'] = 'Message must be at least 10 characters long';
        } else {
            $data['message'] = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Check if there are no validation errors
    if (empty($errors)) {
        // In a real application, you would save to database or send an email here
        // For this example, we'll just show a success message
        
        // Example of saving form data (in a real app, use a database)
        $form_data = [
            'name' => $data['name'],
            'email' => $data['email'],
            'message' => $data['message'],
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Log the submission to a file (optional)
        $log_entry = date('Y-m-d H:i:s') . " - Form submission from {$data['name']} ({$data['email']}): {$data['message']}\n";
        file_put_contents(__DIR__ . '/form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        // Set success message
        $success = "Thank you, {$data['name']}! Your message has been received.";
    }
} else {
    // If not a POST request, initialize empty values
    $data['name'] = '';
    $data['email'] = '';
    $data['message'] = '';
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler Example</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
            border: 1px solid #c3e6cb;
        }
        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }
        button {
            background-color: #007cba;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #005a87;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success)): ?>
        <div class="success"><?php echo $success; ?></div>
        <p><a href="">Submit another message</a></p>
    <?php elseif (!empty($errors)): ?>
        <div class="error-message">Please fix the following errors:</div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo isset($data['name']) ? $data['name'] : ''; ?>" required>
            <?php if (isset($errors['name'])): ?>
                <div class="error"><?php echo $errors['name']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo isset($data['email']) ? $data['email'] : ''; ?>" required>
            <?php if (isset($errors['email'])): ?>
                <div class="error"><?php echo $errors['email']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" required><?php echo isset($data['message']) ? $data['message'] : ''; ?></textarea>
            <?php if (isset($errors['message'])): ?>
                <div class="error"><?php echo $errors['message']; ?></div>
            <?php endif; ?>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <h3>How this form handler works:</h3>
    <ul>
        <li>Validates required fields</li>
        <li>Sanitizes input to prevent XSS attacks</li>
        <li>Validates email format</li>
        <li>Saves form submissions to a log file</li>
        <li>Provides user feedback</li>
    </ul>
</body>
</html>