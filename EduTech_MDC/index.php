<?php
session_start();
require_once 'cn.php';

$error = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // El método trim() elimina cualquier espacio en blanco accidental al inicio o final
    $username = isset($_POST['username']) ? trim($_POST['username']) : '';
    $password = isset($_POST['password']) ? trim($_POST['password']) : '';

    if (!empty($username) && !empty($password)) {
        try {
            // Buscamos al usuario de forma directa y limpia
            $stmt = $pdo->prepare("SELECT * FROM usuarios WHERE username = ? LIMIT 1");
            $stmt->execute([$username]);
            $user = $stmt->fetch();

            if ($user) {
                // Obtenemos la contraseña almacenada en la base de datos (con P o p)
                $db_pass = isset($user['Password_hash']) ? $user['Password_hash'] : (isset($user['password_hash']) ? $user['password_hash'] : '');

                // Comparación directa de texto idéntico
                if ($password === trim($db_pass)) {
                    $_SESSION['usuario_id'] = $user['id_usuario'];
                    $_SESSION['username']   = $user['username'];
                    $_SESSION['id_rol']     = $user['id_rol'];
                    
                    header("Location: panelprincipal.php");
                    exit;
                } else {
                    $error = "La contraseña escrita no coincide con la base de datos.";
                }
            } else {
                $error = "El usuario '" . htmlspecialchars($username) . "' no existe en la base de datos.";
            }
        } catch (PDOException $e) {
            $error = "Error en MariaDB: " . $e->getMessage();
        }
    } else {
        $error = "Por favor, rellena todos los campos.";
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error de Acceso - EduTech MDC</title>
    <link rel="stylesheet" href="estilo.css">
</head>
<body class="login-container">
    <div class="login-card">
        <h2>Error de Acceso</h2>
        <p class="error-msg" style="background: #220a0a; padding: 10px; border-radius: 4px; font-size: 14px;">
            <?php echo !empty($error) ? $error : "Acceso no válido."; ?>
        </p>
        <a href="paneldeacceso.html" class="btn-submit" style="display:block; text-align:center; text-decoration:none; margin-top:15px;">Volver a intentar</a>
    </div>
</body>
</html>
+-