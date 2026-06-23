<?php
session_start();
require_once "cn.php";

// PROTEGER PANEL
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}

$modulo = $_GET['mod'] ?? 'admin_dashboard';
$id_rol = $_SESSION['id_rol'];
$username = $_SESSION['username'];
$id_usuario = $_SESSION['usuario_id'];

// LOG DE ACTIVIDAD (opcional pero útil)
$stmt_log = $pdo->prepare("INSERT INTO bitacora (id_usuario, accion, tabla_afectada) VALUES (?, ?, ?)");
$stmt_log->execute([$id_usuario, "Accedió a: " . $modulo, "N/A"]);

// GUARDAR ESTUDIANTE (ejemplo tuyo)
$mensaje_alerta = "";
if (isset($_POST['btn_guardar']) && $id_rol == 1) {
    $stmt = $pdo->prepare("
        INSERT INTO estudiantes (nom_estudiante, ape_estudiante, fech_nac, grado, genero)
        VALUES (?, ?, ?, ?, ?)
    ");

    if ($stmt->execute([
        $_POST['nom_estudiante'],
        $_POST['ape_estudiante'],
        $_POST['fech_nac'],
        $_POST['grado'],
        $_POST['genero']
    ])) {
        $mensaje_alerta = "<p style='color:green;'>¡Estudiante guardado!</p>";
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>EduTech MDC</title>
    <link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="dashboard">

    <aside class="sidebar">

        <h2>EduTech MDC</h2>

        <a href="panelprincipal.php?mod=admin_dashboard">Dashboard</a>
        <a href="panelprincipal.php?mod=estudiantes">Estudiantes</a>
        <a href="panelprincipal.php?mod=calificaciones">Calificaciones</a>
        <a href="panelprincipal.php?mod=usuarios">Usuarios</a>

        <!-- LOGOUT CORRECTO -->
        <a href="panelprincipal.php?mod=logout" style="color:red;">Cerrar Sesión</a>

    </aside>

    <main class="main-content">

        <?php
        switch ($modulo) {

            case 'admin_dashboard':
                echo "<h1>Bienvenido $username</h1>";

                $logs = $pdo->query("SELECT * FROM bitacora ORDER BY fecha_hora DESC LIMIT 10")
                            ->fetchAll(PDO::FETCH_ASSOC);

                echo "<table class='data-table'>
                        <tr><th>Usuario</th><th>Acción</th><th>Fecha</th></tr>";

                foreach ($logs as $l) {
                    echo "<tr>
                            <td>{$l['id_usuario']}</td>
                            <td>{$l['accion']}</td>
                            <td>{$l['fecha_hora']}</td>
                          </tr>";
                }

                echo "</table>";
                break;

            case 'estudiantes':
                echo $mensaje_alerta;
                include "mod_estudiantes.php";
                break;

            case 'calificaciones':
                include "mod_calificaciones.php";
                break;

            case 'usuarios':
                include "mod_control_usuarios.php";
                break;

            case 'logout':

                // 🔥 LOGOUT REAL AQUÍ MISMO
                $_SESSION = [];
                session_unset();
                session_destroy();

                header("Location: index.php");
                exit;

            default:
                echo "<h1>Módulo no encontrado</h1>";
                break;
        }
        ?>

    </main>

</div>

</body>
</html>