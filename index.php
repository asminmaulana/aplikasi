<?php
session_start();
if (isset($_SESSION['login_admin'])) {
    header("Location: admin/dashboard.php");
    exit();
}
if (isset($_SESSION['login_siswa'])) {
    header("Location: siswa/dashboard.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Login | SMAN 2 CIKARANG SELATAN</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="login-container">
        <h2>Login Aplikasi Absensi</h2>
        <form method="POST" action="">
            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <label>Login sebagai:</label>
            <select name="role">
                <option value="admin">Admin</option>
                <option value="siswa">Siswa</option>
            </select>

            <button type="submit" name="login">Login</button>
        </form>
    </div>

    <?php
    include "includes/koneksi.php";
    if (isset($_POST['login'])) {
        $user = $_POST['username'];
        $pass = $_POST['password'];
        $role = $_POST['role'];

        if ($role == 'admin') {
            if ($user == "admin" && $pass == "123") {
                $_SESSION['login_admin'] = true;
                header("Location: admin/dashboard.php");
                exit();
            } else {
                echo "<p class='error'>Username/password admin salah!</p>";
            }
        } elseif ($role == 'siswa') {
            $cek = mysqli_query($koneksi, "SELECT * FROM siswa WHERE username='$user' AND password='$pass'");
            if (mysqli_num_rows($cek) > 0) {
                $_SESSION['login_siswa'] = true;
                $_SESSION['siswa'] = mysqli_fetch_assoc($cek);
                header("Location: siswa/dashboard.php");
                exit();
            } else {
                echo "<p class='error'>Akun siswa tidak ditemukan!</p>";
            }
        }
    }
    ?>
</body>
</html>
