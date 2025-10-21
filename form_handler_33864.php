<?php
// Form processing script with validation and security measures

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Define allowed file types for file uploads
$allowedFileTypes = ['jpg', 'jpeg', 'png', 'gif', 'pdf', 'txt'];

// Process form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Process text inputs
    $formData = [];
    $errors = [];
    
    foreach ($_POST as $key => $value) {
        if (!empty($value)) {
            $formData[$key] = sanitizeInput($value);
        }
    }
    
    // Process file uploads if any
    if (!empty($_FILES)) {
        foreach ($_FILES as $fieldName => $file) {
            if ($file['error'] == UPLOAD_ERR_OK) {
                $fileExtension = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
                
                if (in_array($fileExtension, $allowedFileTypes)) {
                    $uploadDir = 'uploads/';
                    
                    // Create upload directory if it doesn't exist
                    if (!is_dir($uploadDir)) {
                        mkdir($uploadDir, 0755, true);
                    }
                    
                    $fileName = uniqid() . '_' . basename($file['name']);
                    $targetPath = $uploadDir . $fileName;
                    
                    if (move_uploaded_file($file['tmp_name'], $targetPath)) {
                        $formData[$fieldName . '_file'] = $targetPath;
                    } else {
                        $errors[] = "Error uploading file: " . $file['name'];
                    }
                } else {
                    $errors[] = "File type not allowed: " . $file['name'];
                }
            } elseif ($file['error'] != UPLOAD_ERR_NO_FILE) {
                $errors[] = "File upload error code: " . $file['error'];
            }
        }
    }
    
    // Validate required fields (example: assuming 'name' and 'email' are required)
    if (empty($formData['name'])) {
        $errors[] = "Name is required";
    }
    
    if (empty($formData['email'])) {
        $errors[] = "Email is required";
    } elseif (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Save form data to file
        $logFile = 'form_submissions.txt';
        $timestamp = date('Y-m-d H:i:s');
        
        $logData = "=== Submission at $timestamp ===\n";
        foreach ($formData as $key => $value) {
            if (is_array($value)) {
                $logData .= "$key: " . json_encode($value) . "\n";
            } else {
                $logData .= "$key: $value\n";
            }
        }
        $logData .= "------------------------\n\n";
        
        file_put_contents($logFile, $logData, FILE_APPEND | LOCK_EX);
        
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you for your submission. Your data has been saved.</p>";
        echo "<p><a href=''>Submit another form</a></p>";
    } else {
        // Display errors
        echo "<h2>Errors occurred:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo "<p><a href=''>Go back and try again</a></p>";
    }
} else {
    // Display a simple form for testing
    echo <<<HTML
    <h2>Sample Form</h2>
    <form method="post" enctype="multipart/form-data">
        <div>
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" required><br>
        </div>
        <div>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br>
        </div>
        <div>
            <label for="message">Message:</label><br>
            <textarea id="message" name="message"></textarea><br>
        </div>
        <div>
            <label for="attachment">Attachment (optional):</label><br>
            <input type="file" id="attachment" name="attachment"><br>
        </div>
        <div>
            <input type="submit" value="Submit">
        </div>
    </form>
HTML;
}
?>