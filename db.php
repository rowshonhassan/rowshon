<?php
$host = "localhost";
$username = "root";
$password = "";
$database = "pet_rescue";





// Create connection
$conn = new mysqli($host, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
