<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and saves to file
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to save form data to file
function saveFormData($data) {
    $filename = 'form_submissions_' . date('Y-m-d') . '.txt';
    $line = date('Y-m-d H:i:s') . " - " . json_encode($data) . "\n";
    file_put_contents($filename, $line, FILE_APPEND | LOCK_EX);
    return $filename;
}

// Process form only if it's a POST request
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = array();
    $formData = array();
    
    // Process name
    if (empty($_POST["name"])) {
        $errors[] = "Name is required";
    } else {
        $formData['name'] = sanitizeInput($_POST["name"]);
        if (strlen($formData['name']) < 2) {
            $errors[] = "Name must be at least 2 characters long";
        }
    }
    
    // Process email
    if (empty($_POST["email"])) {
        $errors[] = "Email is required";
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (validateEmail($email)) {
            $formData['email'] = $email;
        } else {
            $errors[] = "Invalid email format";
        }
    }
    
    // Process message (optional, but sanitize if provided)
    if (!empty($_POST["message"])) {
        $formData['message'] = sanitizeInput($_POST["message"]);
    } else {
        $formData['message'] = '';
    }
    
    // Check for any errors
    if (empty($errors)) {
        // Save form data to file
        $savedFile = saveFormData($formData);
        
        // Success response
        $result = array(
            'status' => 'success',
            'message' => 'Form submitted successfully!',
            'saved_file' => $savedFile,
            'data' => $formData
        );
    } else {
        // Error response
        $result = array(
            'status' => 'error',
            'message' => 'There were errors in your submission',
            'errors' => $errors,
            'data' => $formData
        );
    }
} else {
    // If not a POST request, show the form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
            .error { color: red; }
            .success { color: green; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <?php if (isset($result)): ?>
            <?php if ($result['status'] == 'success'): ?>
                <div class="success"><?php echo $result['message']; ?></div>
            <?php else: ?>
                <div class="error">
                    <p><?php echo $result['message']; ?></p>
                    <ul>
                        <?php foreach ($result['errors'] as $error): ?>
                            <li><?php echo $error; ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>
        <?php endif; ?>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
    return; // End execution after showing the form
}

// Output the result as JSON if accessed via AJAX or just show the form again
if (!empty($result)) {
    if (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) && strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest') {
        header('Content-Type: application/json');
        echo json_encode($result);
    } else {
        // Show the form again with result message
        ?>
        <!DOCTYPE html>
        <html>
        <head>
            <title>Form Result</title>
            <style>
                body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
                .form-group { margin-bottom: 15px; }
                label { display: block; margin-bottom: 5px; font-weight: bold; }
                input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
                button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
                button:hover { background-color: #45a049; }
                .error { color: red; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h2>Contact Form</h2>
            <?php if ($result['status'] == 'success'): ?>
                <div class="success"><?php echo $result['message']; ?></div>
                <p>Form data saved to: <?php echo $result['saved_file']; ?></p>
            <?php else: ?>
                <div class="error">
                    <p><?php echo $result['message']; ?></p>
                    <ul>
                        <?php foreach ($result['errors'] as $error): ?>
                            <li><?php echo $error; ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>
            <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" value="<?php echo isset($formData['name']) ? htmlspecialchars($formData['name']) : ''; ?>" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<?php echo isset($formData['email']) ? htmlspecialchars($formData['email']) : ''; ?>" required>
                </div>
                
                <div class="form-group">
                    <label for="message">Message:</label>
                    <textarea id="message" name="message" rows="5"><?php echo isset($formData['message']) ? htmlspecialchars($formData['message']) : ''; ?></textarea>
                </div>
                
                <button type="submit">Submit</button>
            </form>
        </body>
        </html>
        <?php
    }
}
?>