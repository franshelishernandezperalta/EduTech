<?php
session_start();
require_once "cn.php";

// PROTECCIÓN DE SESIÓN
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}

// SOLO ADMIN
if (!isset($_SESSION['id_rol']) || $_SESSION['id_rol'] != 1) {
    echo "<p style='color:red; font-weight:bold;'>
        Acceso restringido. Solo el administrador puede gestionar usuarios.
    </p>";
    return;
}

// LISTAR USUARIOS
$stmt = $pdo->query("SELECT id_usuario, username, id_rol FROM usuarios ORDER BY id_usuario DESC");
?>

<h3>Usuarios del Sistema</h3>

<table class="data-table" style="width:100%; border-collapse: collapse;">

    <thead>
        <tr>
            <th>ID</th>
            <th>Usuario</th>
            <th>Rol (ID)</th>
        </tr>
    </thead>

    <tbody>
        <?php while ($row = $stmt->fetch()): ?>
        <tr>
            <td><?= htmlspecialchars($row['id_usuario']) ?></td>
            <td><?= htmlspecialchars($row['username']) ?></td>
            <td><?= htmlspecialchars($row['id_rol']) ?></td>
        </tr>
        <?php endwhile; ?>
    </tbody>

</table>

<div style="margin-top:20px; padding:15px; border-top:1px solid #ccc;">

    <h4>Crear Nuevo Usuario</h4>

    <form action="panelprincipal.php?mod=usuarios" method="POST">

        <input type="text" name="nuevo_user" placeholder="Nombre de usuario" required>
        <input type="password" name="nuevo_pass" placeholder="Contraseña" required>

        <select name="nuevo_rol">
            <option value="1">Admin</option>
            <option value="2">Estudiante</option>
            <option value="3">Profesor</option>
        </select>

        <button type="submit" name="btn_crear_usuario">Registrar</button>

    </form>

</div>