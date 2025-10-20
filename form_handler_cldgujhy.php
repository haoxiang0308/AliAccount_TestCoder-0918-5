<?php
/**
 * Form Processing Script
 * Handles form submission, validates data, sanitizes input, and stores data.
 * Random filename: form_handler_cldgujhy.php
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

// Function to validate required fields
function validateRequired($data) {
    return !empty(trim($data));
}

// Main processing logic
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");
    
    // Validation
    $errors = [];
    
    if (!validateRequired($name)) {
        $errors[] = "Name is required";
    }
    
    if (!validateRequired($email)) {
        $errors[] = "Email is required";
    } elseif (!validateEmail($email)) {
        $errors[] = "Invalid email format";
    }
    
    if (!validateRequired($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Prepare data for storage
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to a file (in JSON format for this example)
        $dataFile = 'form_submissions.json';
        $existingData = [];
        
        // Read existing data if file exists
        if (file_exists($dataFile)) {
            $existingData = json_decode(file_get_contents($dataFile), true) ?: [];
        }
        
        // Add new submission
        $existingData[] = $formData;
        
        // Save updated data
        file_put_contents($dataFile, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Success response
        echo json_encode(['status' => 'success', 'message' => 'Form submitted successfully!']);
    } else {
        // Error response
        echo json_encode(['status' => 'error', 'errors' => $errors]);
    }
} else {
    // Display a simple form for testing purposes
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
            .error { color: red; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <div id="response"></div>
        <form id="contactForm" method="post">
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
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            <button type="submit">Submit</button>
        </form>

        <script>
            document.getElementById('contactForm').addEventListener('submit', function(e) {
                e.preventDefault();
                
                const formData = new FormData(this);
                
                fetch('', {
                    method: 'POST',
                    body: formData
                })
                .then(response => response.json())
                .then(data => {
                    const responseDiv = document.getElementById('response');
                    if (data.status === 'success') {
                        responseDiv.innerHTML = '<p style="color: green;">' + data.message + '</p>';
                        document.getElementById('contactForm').reset();
                    } else {
                        let errorHtml = '<div class="error"><ul>';
                        data.errors.forEach(function(error) {
                            errorHtml += '<li>' + error + '</li>';
                        });
                        errorHtml += '</ul></div>';
                        responseDiv.innerHTML = errorHtml;
                    }
                })
                .catch(error => {
                    document.getElementById('response').innerHTML = '<p class="error">An error occurred: ' + error + '</p>';
                });
            });
        </script>
    </body>
    </html>
    <?php
}
?>