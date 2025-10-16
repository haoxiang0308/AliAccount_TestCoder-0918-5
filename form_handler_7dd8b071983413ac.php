<?php
// PHP script to handle form processing
// This script demonstrates handling a basic contact form

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the form processing function
function processForm() {
    $errors = [];
    $success = false;
    
    // Check if form was submitted
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Sanitize and validate input
        $name = trim($_POST['name'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $message = trim($_POST['message'] ?? '');
        
        // Validation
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
        
        // If no errors, process the form
        if (empty($errors)) {
            // Here you could save to database, send email, etc.
            // For this example, we'll just save to a file
            $data = [
                'name' => $name,
                'email' => $email,
                'message' => $message,
                'timestamp' => date('Y-m-d H:i:s')
            ];
            
            // Save to file
            $logFile = 'form_submissions.json';
            $existingData = [];
            
            if (file_exists($logFile)) {
                $existingData = json_decode(file_get_contents($logFile), true) ?: [];
            }
            
            $existingData[] = $data;
            file_put_contents($logFile, json_encode($existingData, JSON_PRETTY_PRINT));
            
            $success = true;
        }
    }
    
    return ['errors' => $errors, 'success' => $success];
}

// Process the form
$result = processForm();

// HTML form
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (!empty($result['errors'])): ?>
        <div class="error">
            <ul>
            <?php foreach ($result['errors'] as $error): ?>
                <li><?php echo htmlspecialchars($error); ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if ($result['success']): ?>
        <div class="success">
            <p>Thank you for your message! It has been submitted successfully.</p>
        </div>
    <?php endif; ?>
    
    <form method="POST" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo htmlspecialchars($_POST['name'] ?? ''); ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo htmlspecialchars($_POST['email'] ?? ''); ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required><?php echo htmlspecialchars($_POST['message'] ?? ''); ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
</body>
</html>