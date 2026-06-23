<?php
session_start();
require_once "cn.php";

$error = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $username = trim($_POST["username"] ?? "");
    $password = trim($_POST["password"] ?? "");

    if ($username && $password) {

        $stmt = $pdo->prepare("SELECT * FROM usuarios WHERE username = ? LIMIT 1");
        $stmt->execute([$username]);
        $user = $stmt->fetch();

        if ($user) {

            $db_pass = $user["password_hash"] ?? $user["Password_hash"];

            if ($password === trim($db_pass)) {

                $_SESSION["usuario_id"] = $user["id_usuario"];
                $_SESSION["username"] = $user["username"];
                $_SESSION["id_rol"] = $user["id_rol"];

                header("Location: panelprincipal.php");
                exit;

            } else {
                $error = "Contraseña incorrecta";
            }

        } else {
            $error = "Usuario no existe";
        }

    } else {
        $error = "Completa todos los campos";
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - EduTech MDC</title>
    <link rel="stylesheet" href="estilo.css">
</head>
<body class="login-container">

<div class="login-card">

    <h2>EduTech MDC</h2>

    <?php if ($error): ?>
        <p style="color:red; background:#220a0a; padding:10px;">
            <?= $error ?>
        </p>
    <?php endif; ?>

    <form method="POST">

        <div class="form-group">
            <label>Usuario</label>
            <input type="text" name="username" required autocomplete="off">
        </div>

        <div class="form-group">
            <label>Contraseña</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn-submit">Ingresar</button>

    </form>

</div>

</body>
</html>