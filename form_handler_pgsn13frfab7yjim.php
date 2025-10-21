<?php
// PHP script to handle form processing
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form data
    $errors = [];
    $success = false;
    
    // Example form fields - adjust these according to your form
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Validation
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Email is not valid';
    }
    
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Here you can save to database, send email, etc.
        // For this example, we'll just save to a file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to file
        $filename = 'form_submissions_' . date('Y-m-d') . '.json';
        $jsonData = json_encode($data, JSON_PRETTY_PRINT);
        
        file_put_contents($filename, $jsonData . "\n", FILE_APPEND | LOCK_EX);
        
        $success = true;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Handler</title>
</head>
<body>
    <?php if (isset($success) && $success): ?>
        <div style="color: green;">Form submitted successfully!</div>
    <?php endif; ?>
    
    <?php if (!empty($errors)): ?>
        <div style="color: red;">
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo htmlspecialchars($error); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <form method="post">
        <div>
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? htmlspecialchars($name) : ''; ?>">
        </div>
        
        <div>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? htmlspecialchars($email) : ''; ?>">
        </div>
        
        <div>
            <label for="message">Message:</label><br>
            <textarea id="message" name="message"><?php echo isset($message) ? htmlspecialchars($message) : ''; ?></textarea>
        </div>
        
        <div>
            <input type="submit" value="Submit">
        </div>
    </form>
</body>
</html>