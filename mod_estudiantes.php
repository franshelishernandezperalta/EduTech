<?php
session_start();
require_once "cn.php";

// PROTECCIÓN DE SESIÓN (IMPORTANTE)
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}

// SOLO SI ESTÁ LOGUEADO PROCESA TODO
$id_usuario = $_SESSION['usuario_id'];

// 1. Lógica de Procesamiento
if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    if (isset($_POST['btn_insertar'])) {

        $stmt = $pdo->prepare("
            INSERT INTO estudiantes 
            (nom_estudiante, ape_estudiante, fech_nac, grado, genero) 
            VALUES (?, ?, ?, ?, ?)
        ");

        $stmt->execute([
            $_POST['nombre'],
            $_POST['apellido'],
            $_POST['fecha'],
            $_POST['grado'],
            $_POST['genero']
        ]);

    } elseif (isset($_POST['btn_eliminar'])) {

        $stmt = $pdo->prepare("DELETE FROM estudiantes WHERE id_estudiante = ?");
        $stmt->execute([$_POST['id']]);

    } elseif (isset($_POST['btn_editar'])) {

        $stmt = $pdo->prepare("
            UPDATE estudiantes 
            SET nom_estudiante=?, ape_estudiante=?, fech_nac=?, grado=?, genero=? 
            WHERE id_estudiante=?
        ");

        $stmt->execute([
            $_POST['nombre'],
            $_POST['apellido'],
            $_POST['fecha'],
            $_POST['grado'],
            $_POST['genero'],
            $_POST['id']
        ]);
    }
}

// Función select género
function renderGeneroSelect($sel = '') {
    $op = ['Masculino', 'Femenino'];
    $html = '<select name="genero" style="padding:4px;">';

    foreach ($op as $o) {
        $selected = ($sel == $o) ? 'selected' : '';
        $html .= "<option value='$o' $selected>$o</option>";
    }

    $html .= '</select>';
    return $html;
}
?>

<h3>Gestión de Estudiantes</h3>

<!-- FORM INSERTAR -->
<form method="POST" style="background: #eef6ff; padding: 15px; margin-bottom: 20px; border: 1px solid #b3d7ff; border-radius: 5px;">

    <input type="text" name="nombre" placeholder="Nombre" required style="padding:5px;">
    <input type="text" name="apellido" placeholder="Apellido" required style="padding:5px;">
    <input type="date" name="fecha" required style="padding:5px;">
    <input type="text" name="grado" placeholder="Grado" style="padding:5px;">

    <?php echo renderGeneroSelect(); ?>

    <button type="submit" name="btn_insertar" style="background:#28a745; color:white; border:none; padding:5px 15px; cursor:pointer;">
        Insertar
    </button>

</form>

<!-- TABLA -->
<table style="width:100%; border-collapse: collapse; margin-top: 10px;">

    <thead>
        <tr style="background:#007bff; color:white;">
            <th>Nombre</th>
            <th>Apellido</th>
            <th>Fecha Nac.</th>
            <th>Grado</th>
            <th>Género</th>
            <th>Acciones</th>
        </tr>
    </thead>

    <tbody>

    <?php
    $estudiantes = $pdo->query("SELECT * FROM estudiantes ORDER BY ape_estudiante ASC");

    while($e = $estudiantes->fetch(PDO::FETCH_ASSOC)):
    ?>

        <form method="POST">
        <tr>

            <input type="hidden" name="id" value="<?= $e['id_estudiante'] ?>">

            <td><input type="text" name="nombre" value="<?= htmlspecialchars($e['nom_estudiante']) ?>"></td>
            <td><input type="text" name="apellido" value="<?= htmlspecialchars($e['ape_estudiante']) ?>"></td>
            <td><input type="date" name="fecha" value="<?= $e['fech_nac'] ?>"></td>
            <td><input type="text" name="grado" value="<?= htmlspecialchars($e['grado'] ?? '') ?>"></td>

            <td><?= renderGeneroSelect($e['genero'] ?? '') ?></td>

            <td style="white-space:nowrap;">
                <button type="submit" name="btn_editar">Guardar</button>
                <button type="submit" name="btn_eliminar" onclick="return confirm('¿Eliminar estudiante?')">
                    Eliminar
                </button>
            </td>

        </tr>
        </form>

    <?php endwhile; ?>

    </tbody>

</table>