<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowedMethods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowedMethods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize variables
    $name = '';
    $email = '';
    $message = '';
    $errors = [];
    
    // Sanitize and validate input
    if (isset($_POST['name'])) {
        $name = trim(filter_input(INPUT_POST, 'name', FILTER_SANITIZE_STRING));
        if (empty($name)) {
            $errors[] = 'Name is required';
        } elseif (strlen($name) < 2) {
            $errors[] = 'Name must be at least 2 characters long';
        }
    }
    
    if (isset($_POST['email'])) {
        $email = trim(filter_input(INPUT_POST, 'email', FILTER_SANITIZE_EMAIL));
        if (empty($email)) {
            $errors[] = 'Email is required';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = 'Email format is invalid';
        }
    }
    
    if (isset($_POST['message'])) {
        $message = trim(filter_input(INPUT_POST, 'message', FILTER_SANITIZE_STRING));
        if (empty($message)) {
            $errors[] = 'Message is required';
        } elseif (strlen($message) < 10) {
            $errors[] = 'Message must be at least 10 characters long';
        }
    }
    
    // Process if no errors
    if (empty($errors)) {
        // Here you could save to database, send email, etc.
        // For this example, we'll just display success message
        
        // Log form submission (in a real application you'd use a proper logging system)
        $logEntry = date('Y-m-d H:i:s') . " - Form submitted by: $name, Email: $email\n";
        file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $success = true;
    } else {
        $success = false;
    }
} else {
    // Initialize variables for GET request
    $name = $email = $message = '';
    $errors = [];
    $success = false;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
        .btn { background: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        .btn:hover { background: #005a87; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success) && $success): ?>
        <div class="success">Thank you, <?php echo htmlspecialchars($name); ?>! Your message has been received.</div>
    <?php endif; ?>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo htmlspecialchars($error); ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" required><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
        </div>
        
        <button type="submit" class="btn">Submit</button>
    </form>
</body>
</html>