USE HabitTrackPro;
-- =====================================================
-- Se mostrarán todos los registros de hábitos cuyo estado sea “activo”.
-- =====================================================
SELECT *
FROM Habito
WHERE estado = 'activo';

-- =====================================================
-- Se mostrarán solamente las columnas nombre y email de los usuarios.
-- =====================================================
SELECT nombre, email
FROM Usuario;

-- =====================================================
-- Se obtendrán únicamente los títulos y estados de las metas que actualmente estén en progreso.
-- =====================================================
SELECT titulo, estado
FROM Meta
WHERE estado = 'en_progreso';

-- =====================================================
-- Se mostrará una lista con el nombre de cada usuario y los hábitos asociados a dicho usuario.
-- =====================================================
SELECT Usuario.nombre AS usuario,
       Habito.nombre AS habito
FROM Usuario
JOIN Habito
ON Usuario.id_usuario = Habito.id_usuario;

-- =====================================================
-- Se mostrará cada usuario junto con la cantidad total de hábitos registrados en el sistema.
-- =====================================================
SELECT id_usuario,
       COUNT(id_habito) AS total_habitos
FROM Habito
GROUP BY id_usuario;

