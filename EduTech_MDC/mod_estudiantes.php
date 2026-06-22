<?php
// 1. Lógica de Procesamiento
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    if (isset($_POST['btn_insertar'])) {
        $stmt = $pdo->prepare("INSERT INTO estudiantes (nom_estudiante, ape_estudiante, fech_nac, grado, genero) VALUES (?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['nombre'], $_POST['apellido'], $_POST['fecha'], $_POST['grado'], $_POST['genero']]);
    } elseif (isset($_POST['btn_eliminar'])) {
        $stmt = $pdo->prepare("DELETE FROM estudiantes WHERE id_estudiante = ?");
        $stmt->execute([$_POST['id']]);
    } elseif (isset($_POST['btn_editar'])) {
        $stmt = $pdo->prepare("UPDATE estudiantes SET nom_estudiante=?, ape_estudiante=?, fech_nac=?, grado=?, genero=? WHERE id_estudiante=?");
        $stmt->execute([$_POST['nombre'], $_POST['apellido'], $_POST['fecha'], $_POST['grado'], $_POST['genero'], $_POST['id']]);
    }
}

// Función para el select de género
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

<form method="POST" style="background: #eef6ff; padding: 15px; margin-bottom: 20px; border: 1px solid #b3d7ff; border-radius: 5px;">
    <input type="text" name="nombre" placeholder="Nombre" required style="padding:5px;">
    <input type="text" name="apellido" placeholder="Apellido" required style="padding:5px;">
    <input type="date" name="fecha" required style="padding:5px;">
    <input type="text" name="grado" placeholder="Grado" style="padding:5px;">
    <?php echo renderGeneroSelect(); ?>
    <button type="submit" name="btn_insertar" style="background:#28a745; color:white; border:none; padding:5px 15px; cursor:pointer;">Insertar</button>
</form>

<table class="tabla-notas" style="width:100%; border-collapse: collapse; margin-top: 10px;">
    <thead>
        <tr style="background:#007bff; color:white;">
            <th style="padding: 10px;">Nombre</th>
            <th style="padding: 10px;">Apellido</th>
            <th style="padding: 10px;">Fecha Nac.</th>
            <th style="padding: 10px;">Grado</th>
            <th style="padding: 10px;">Género</th>
            <th style="padding: 10px;">Acciones</th>
        </tr>
    </thead>
    <tbody>
    <?php
    $estudiantes = $pdo->query("SELECT * FROM estudiantes ORDER BY ape_estudiante ASC");
    while($e = $estudiantes->fetch(PDO::FETCH_ASSOC)):
        echo '<form method="POST">';
        echo '<tr>';
        echo '<input type="hidden" name="id" value="'.$e['id_estudiante'].'">';
        echo '<td style="padding:8px;"><input type="text" name="nombre" value="'.htmlspecialchars($e['nom_estudiante']).'" style="width:90%;"></td>';
        echo '<td style="padding:8px;"><input type="text" name="apellido" value="'.htmlspecialchars($e['ape_estudiante']).'" style="width:90%;"></td>';
        echo '<td style="padding:8px;"><input type="date" name="fecha" value="'.$e['fech_nac'].'" style="width:90%;"></td>';
        echo '<td style="padding:8px;"><input type="text" name="grado" value="'.htmlspecialchars($e['grado'] ?? '').'" style="width:90%;"></td>';
        echo '<td style="padding:8px;">'.renderGeneroSelect($e['genero'] ?? '').'</td>';
        echo '<td style="padding: 8px; text-align: center; white-space: nowrap;">
                <button type="submit" name="btn_editar" class="btn-action btn-edit" title="Guardar Cambios">Guardar</button>
                <button type="submit" name="btn_eliminar" class="btn-action btn-delete" onclick="return confirm(\'¿Eliminar estudiante?\')" title="Eliminar">Eliminar</button>
              </td>';
        echo '</tr>';
        echo '</form>';
    endwhile;
    ?>
    </tbody>
</table>

<style>
/* Estilos para los botones */
.btn-action { border: none; padding: 6px 10px; border-radius: 4px; cursor: pointer; font-size: 14px; margin: 0 2px; }
.btn-edit { background-color: #e3f2fd; color: #1976d2; }
.btn-delete { background-color: #ffebee; color: #d32f2f; }
</style>