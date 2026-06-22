<?php
// --- 1. LÓGICA DE GUARDADO (Corregida para evitar errores de tipo) ---
if (isset($_POST['btn_guardar_notas'])) {
    $asignatura_id = $_POST['asignatura_id'];
    
    foreach ($_POST['calificaciones'] as $id_est => $val) {
        // Validamos que si el campo está vacío, envíe 0
        $nota = (isset($val['nota']) && $val['nota'] !== '') ? $val['nota'] : 0;
        $asist = (isset($val['asist']) && $val['asist'] !== '') ? $val['asist'] : 0;

        $stmt = $pdo->prepare("INSERT INTO calificaciones (id_estudiante, id_asignatura, nota, asistencia) 
                               VALUES (?, ?, ?, ?) 
                               ON DUPLICATE KEY UPDATE nota=?, asistencia=?");
        $stmt->execute([$id_est, $asignatura_id, $nota, $asist, $nota, $asist]);
    }
    echo "<p style='color:green; font-weight:bold;'>Calificaciones guardadas exitosamente.</p>";
}
?>

<h3>Registro de Calificaciones</h3>

<form method="POST" style="background: #eef6ff; padding: 15px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #b3d7ff;">
    <select name="asignatura_id" required style="padding: 8px; width: 250px;">
        <option value="">Seleccione una asignatura...</option>
        <?php
        $asigs = $pdo->query("SELECT * FROM asignatura");
        while($m = $asigs->fetch()){
            $sel = (isset($_POST['asignatura_id']) && $_POST['asignatura_id'] == $m['id_asignatura']) ? 'selected' : '';
            echo "<option value='".$m['id_asignatura']."' $sel>".htmlspecialchars($m['nombre_asignatura'])."</option>";
        }
        ?>
    </select>
    <button type="submit" name="btn_buscar" style="padding: 8px 15px; background: #007bff; color: white; border: none; cursor: pointer; border-radius: 4px;">Cargar Alumnos</button>
</form>

<?php if(isset($_POST['asignatura_id'])): ?>
<form method="POST">
    <input type="hidden" name="asignatura_id" value="<?php echo $_POST['asignatura_id']; ?>">
    
    <table class="tabla-notas" style="width:100%; border-collapse: collapse; border: 1px solid #ddd;">
        <thead>
            <tr style="background:#007bff; color:#fff;">
                <th style="padding: 12px; text-align: left;">Estudiante</th>
                <th style="padding: 12px; text-align: center;">Nota</th>
                <th style="padding: 12px; text-align: center;">Asistencia</th>
            </tr>
        </thead>
        <tbody>
        <?php
        $estudiantes = $pdo->query("SELECT id_estudiante, nom_estudiante, ape_estudiante FROM estudiantes ORDER BY ape_estudiante ASC");
        
        while($e = $estudiantes->fetch()):
            $res = $pdo->prepare("SELECT nota, asistencia FROM calificaciones WHERE id_estudiante=? AND id_asignatura=?");
            $res->execute([$e['id_estudiante'], $_POST['asignatura_id']]);
            $d = $res->fetch();
        ?>
            <tr style="border-bottom: 1px solid #eee;">
                <td style="padding: 10px;"><?php echo htmlspecialchars($e['ape_estudiante'] . ", " . $e['nom_estudiante']); ?></td>
                <td style="padding: 10px; text-align: center;">
                    <input type="number" step="0.1" name="calificaciones[<?php echo $e['id_estudiante']; ?>][nota]" 
                           value="<?php echo isset($d['nota']) ? $d['nota'] : ''; ?>" style="width:80px; text-align:center; padding: 5px;">
                </td>
                <td style="padding: 10px; text-align: center;">
                    <input type="number" name="calificaciones[<?php echo $e['id_estudiante']; ?>][asist]" 
                           value="<?php echo isset($d['asistencia']) ? $d['asistencia'] : ''; ?>" style="width:80px; text-align:center; padding: 5px;">
                </td>
            </tr>
        <?php endwhile; ?>
        </tbody>
    </table>
    <button type="submit" name="btn_guardar_notas" style="margin-top:20px; padding: 12px 30px; background: #28a745; color: white; border: none; cursor: pointer; border-radius: 4px; font-weight: bold;">
        Guardar Calificaciones
    </button>
</form>
<?php endif; ?>