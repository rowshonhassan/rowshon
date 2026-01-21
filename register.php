<?php include "db.php"; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans flex items-center justify-center min-h-screen">
    <div class="flex w-full max-w-4xl bg-white shadow-lg rounded-lg overflow-hidden">
        <div class="w-1/2 bg-orange-500 text-white p-10 flex flex-col items-center justify-center">
            <h2 class="text-2xl font-semibold mb-4">Help for farmar</h2>
            <img src="./planting.png" alt="Pet Illustration" class="mb-4">
            <h1 class="text-3xl font-bold">AGRI</h1>
        </div>
        <div class="w-1/2 p-10">
            <h2 class="text-3xl font-bold mb-6">Register</h2>

            <?php
            if (isset($_POST['register'])) {
                $name = htmlspecialchars($_POST['name']);
                $email = htmlspecialchars($_POST['email']);
                $pass = password_hash($_POST['password'], PASSWORD_DEFAULT);
                $role = htmlspecialchars($_POST['role']);

                $pic_path = NULL;
                if (!empty($_FILES['profile_pic']['name'])) {
                    $filename = time() . "_" . basename($_FILES["profile_pic"]["name"]);
                    $target = "uploads/" . $filename;
                    if (move_uploaded_file($_FILES["profile_pic"]["tmp_name"], $target)) {
                        $pic_path = $target;
                    }
                }

                // ✅ Check if email already exists
                $check = $conn->prepare("SELECT id FROM users WHERE email = ?");
                $check->bind_param("s", $email);
                $check->execute();
                $check->store_result();

                if ($check->num_rows > 0) {
                    echo '<p class="text-red-500 mb-4">This email is already registered. Please <a href="login.php" class="underline">login here</a>.</p>';
                } else {
                    // Insert new user (created_at auto-fills)
                    $stmt = $conn->prepare("INSERT INTO users (name, email, password, role, profile_pic) VALUES (?, ?, ?, ?, ?)");
                    $stmt->bind_param("sssss", $name, $email, $pass, $role, $pic_path);

                    if ($stmt->execute()) {
                        echo '<p class="text-green-500 mb-4">Registered successfully as ' . $role . '! <a href="login.php" class="underline">Login here</a>.</p>';
                    } else {
                        echo '<p class="text-red-500 mb-4">Error: ' . $stmt->error . '</p>';
                    }
                }
            }
            ?>

            <form method="post" enctype="multipart/form-data" class="space-y-4">
                <div>
                    <label class="block text-gray-700">Name</label>
                    <input type="text" name="name" class="w-full p-2 border rounded" required>
                </div>
                <div>
                    <label class="block text-gray-700">Email</label>
                    <input type="email" name="email" class="w-full p-2 border rounded" required>
                </div>
                <div>
                    <label class="block text-gray-700">Password</label>
                    <input type="password" name="password" class="w-full p-2 border rounded" required>
                </div>
                <div>
                    <label class="block text-gray-700">Select Role</label>
                    <select name="role" class="w-full p-2 border rounded" required>
                        <option value="">-- Select Role --</option>
                        <option value="vet">--</option>
                        <option value="member">Farmar</option>
                        <option value="volunteer">Volunteer</option>
                    </select>
                </div>
                <div>
                    <label class="block text-gray-700">Profile Picture (optional)</label>
                    <input type="file" name="profile_pic" class="w-full p-2 border rounded">
                </div>
                <button type="submit" name="register" class="w-full bg-orange-500 text-white p-2 rounded-lg hover:bg-orange-600">Register</button>
            </form>

            <p class="mt-4 text-center">
                <a href="login.php" class="text-orange-500 hover:underline">Already registered? Log-in</a>
            </p>
        </div>
    </div>
</body>
</html>
