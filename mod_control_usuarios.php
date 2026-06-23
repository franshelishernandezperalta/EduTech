<?php
session_start();
require_once "cn.php";

// SEGURIDAD: si no hay sesión, salir
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}

// SOLO ADMIN
if (!isset($_SESSION['id_rol']) || $_SESSION['id_rol'] != 1) {
    echo "<p style='color:red; font-weight:bold;'>Acceso restringido. Solo el administrador puede ver esta sección.</p>";
    return;
}

// CREAR USUARIO
if (isset($_POST['btn_crear_usuario'])) {

    $user = trim($_POST['nuevo_user']);
    $pass = password_hash($_POST['nuevo_pass'], PASSWORD_DEFAULT);
    $rol  = $_POST['nuevo_rol'];

    $stmt = $pdo->prepare("INSERT INTO usuarios (username, password_hash, id_rol) VALUES (?, ?, ?)");

    if ($stmt->execute([$user, $pass, $rol])) {
        echo "<p style='color:green;'>Usuario creado con éxito.</p>";
    }
}

// LISTAR USUARIOS
$usuarios = $pdo->query("SELECT id_usuario, username, id_rol FROM usuarios")->fetchAll(PDO::FETCH_ASSOC);
?>

<div class="stats-grid" style="margin-bottom: 20px;">
    <div class="stat-card" style="border-left-color: #6c757d;">
        <h3><?= count($usuarios) ?></h3>
        <p>Usuarios Registrados</p>
    </div>
</div>

<h3>Usuarios del Sistema</h3>

<table class="data-table" style="width:100%; border-collapse: collapse; background: #fff;">
    <thead>
        <tr style="background:#f4f4f4;">
            <th style="padding:10px;">ID</th>
            <th>Nombre de Usuario</th>
            <th>Rol ID</th>
        </tr>
    </thead>

    <tbody>
        <?php foreach ($usuarios as $u): ?>
        <tr>
            <td style="padding:10px;"><?= $u['id_usuario'] ?></td>
            <td><?= htmlspecialchars($u['username']) ?></td>
            <td><?= $u['id_rol'] ?></td>
        </tr>
        <?php endforeach; ?>
    </tbody>
</table>

<div style="margin-top: 30px; padding: 20px; background: #f9f9f9; border-radius: 8px;">
    <h4>Registrar Nuevo Usuario</h4>

    <form method="POST">

        <input type="text" name="nuevo_user" placeholder="Nombre de usuario" required style="padding:8px; width:200px;">

        <input type="password" name="nuevo_pass" placeholder="Contraseña" required style="padding:8px; width:200px;">

        <select name="nuevo_rol" style="padding:8px;">
            <option value="1">Administrador</option>
            <option value="2">Estudiante</option>
            <option value="3">Profesor</option>
        </select>

        <button type="submit" name="btn_crear_usuario" style="padding:8px 15px; background:#0056b3; color:white; border:none; cursor:pointer;">
            Crear Usuario
        </button>

    </form>
</div>