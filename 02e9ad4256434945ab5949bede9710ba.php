<?php
/**
 * Database Connection Script
 * Connects to a MySQL database
 */

// Database configuration
$host = 'localhost';
$port = 3306;
$username = 'your_username';
$password = 'your_password';
$database = 'your_database';

// Create connection
$conn = new mysqli($host, $username, $password, $database, $port);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to MySQL database: " . $database . "\n";

// Optional: Set charset to utf8mb4
if (!$conn->set_charset("utf8mb4")) {
    echo "Error loading character set utf8mb4: " . $conn->error . "\n";
}

// Example query (uncomment and modify as needed)
/*
$sql = "SELECT * FROM your_table LIMIT 10";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    echo "Results:\n";
    while($row = $result->fetch_assoc()) {
        print_r($row);
    }
} else {
    echo "0 results\n";
}
*/

// Close connection
$conn->close();
?>
