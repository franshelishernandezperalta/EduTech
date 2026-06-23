<?php
session_start();
require_once 'cn.php';

// Verificación de seguridad
if (isset($_SESSION['usuario_id']) && $_SESSION['id_rol'] == 1 && isset($_GET['id'])) {
    
    // Ejecutar el borrado
    $stmt = $pdo->prepare("DELETE FROM estudiantes WHERE id_estudiante = ?");
    $stmt->execute([$_GET['id']]);
    
    // Redirección inmediata al panel
    header("Location: panelprincipal.php?mod=estudiantes&status=deleted");
    exit;
} else {
    // Si alguien intenta entrar a eliminar.php sin permiso o sin ID, lo mandamos al panel
    header("Location: panelprincipal.php?mod=estudiantes");
    exit;
}
?>