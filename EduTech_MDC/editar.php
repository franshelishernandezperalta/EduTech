<?php
session_start();
require_once 'cn.php';

if (!isset($_SESSION['usuario_id'])) { die("Acceso denegado."); }

// PROCESAR ACTUALIZACIÓN
if (isset($_POST['btn_actualizar'])) {
    $stmt = $pdo->prepare("UPDATE estudiantes SET Nom_estudiante=?, Ape_estudiante=?, Fech_nac=?, grado=? WHERE id_estudiante=?");
    $stmt->execute([$_POST['nom_estudiante'], $_POST['ape_estudiante'], $_POST['fech_nac'], $_POST['grado'], $_POST['id_estudiante']]);
    header("Location: panelprincipal.php?mod=estudiantes&status=updated");
    exit;
}

// OBTENER DATOS
if (!isset($_GET['id'])) { header("Location: panelprincipal.php?mod=estudiantes"); exit; }
$stmt = $pdo->prepare("SELECT * FROM estudiantes WHERE id_estudiante = ?");
$stmt->execute([$_GET['id']]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$row) { die("Estudiante no encontrado."); }
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar</title>
    <link rel="stylesheet" href="estilo.css">
</head>
<body>
    <div style="max-width: 500px; margin: 50px auto; padding: 20px; border: 1px solid #ccc;">
        <h2>Editar Estudiante</h2>
        <form action="editar.php" method="POST">
            <input type="hidden" name="id_estudiante" value="<?php echo $row['id_estudiante']; ?>">
            
            <label>Nombre:</label>
            <input type="text" name="nom_estudiante" value="<?php echo isset($row['Nom_estudiante']) ? $row['Nom_estudiante'] : $row['nom_estudiante']; ?>" required style="width:100%; margin-bottom:10px;">
            
            <label>Apellido:</label>
            <input type="text" name="ape_estudiante" value="<?php echo isset($row['Ape_estudiante']) ? $row['Ape_estudiante'] : $row['ape_estudiante']; ?>" required style="width:100%; margin-bottom:10px;">
            
            <label>Fecha Nacimiento:</label>
            <input type="date" name="fech_nac" value="<?php echo isset($row['Fech_nac']) ? $row['Fech_nac'] : $row['fech_nac']; ?>" required style="width:100%; margin-bottom:10px;">
            
            <label>Grado:</label>
            <input type="text" name="grado" value="<?php echo $row['grado']; ?>" required style="width:100%; margin-bottom:10px;">
            
            <button type="submit" name="btn_actualizar">Guardar Cambios</button>
        </form>
    </div>
</body>
</html>
