<?php
session_start();
require_once "cn.php";

// PROTECCIÓN DE SESIÓN
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}

// ID del estudiante (IMPORTANTE: debe coincidir con tu BD)
$id_estudiante = $_SESSION['usuario_id'];

// CONSULTA
$stmt = $pdo->prepare("
    SELECT c.nota, a.nombre_asignatura 
    FROM calificaciones c
    INNER JOIN asignatura a ON c.id_asignatura = a.id_asignatura
    WHERE c.id_estudiante = ?
");

$stmt->execute([$id_estudiante]);
$notas = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<div class="vista-estudiante">

    <h3>Mis Calificaciones Oficiales</h3>

    <?php if (!empty($notas)): ?>

        <table class="data-table" style="width:100%; border-collapse: collapse; margin-top:15px; border: 1px solid #ddd;">

            <tr style="background:#007bff; color:white;">
                <th style="padding: 10px;">Asignatura</th>
                <th style="padding: 10px;">Calificación</th>
                <th style="padding: 10px;">Estado / Rendimiento</th>
            </tr>

            <?php foreach ($notas as $fila): ?>

                <?php
                    $nota = (float)$fila['nota'];
                    $color = ($nota >= 70) ? '#28a745' : '#dc3545';
                ?>

                <tr style="border-bottom: 1px solid #eee;">

                    <td style="padding: 10px;">
                        <?= htmlspecialchars($fila['nombre_asignatura']) ?>
                    </td>

                    <td style="padding: 10px; text-align: center; font-weight: bold;">
                        <?= $nota ?>
                    </td>

                    <td style="padding: 10px;">

                        <div style="background:#eee; width:150px; height:12px; border-radius:6px; overflow:hidden; display:inline-block; vertical-align:middle;">
                            <div style="background:<?= $color ?>; width:<?= $nota ?>%; height:100%;"></div>
                        </div>

                        <span style="margin-left: 10px; color: <?= $color ?>; font-weight: bold;">
                            <?= ($nota >= 70) ? 'Aprobado' : 'Reprobado' ?>
                        </span>

                    </td>

                </tr>

            <?php endforeach; ?>

        </table>

    <?php else: ?>

        <p style="padding:15px; background:#fff3cd;">
            No se encontraron calificaciones registradas para tu cuenta.
        </p>

    <?php endif; ?>

</div>