USE HabitTrackPro;
-- =====================================================
-- Insert Usuario
-- =====================================================
INSERT INTO Usuario (nombre, email, contrasena, fecha_registro)
VALUES
('Axel Mendoza', 'axel@gmail.com', '1234', '2025-01-10'),
('Maria Lopez', 'maria@gmail.com', '1234', '2025-01-11'),
('Carlos Perez', 'carlos@gmail.com', '1234', '2025-01-12'),
('Ana Torres', 'ana@gmail.com', '1234', '2025-01-13'),
('Luis Herrera', 'luis@gmail.com', '1234', '2025-01-14'),
('Sofia Ruiz', 'sofia@gmail.com', '1234', '2025-01-15'),
('Daniel Castro', 'daniel@gmail.com', '1234', '2025-01-16'),
('Valeria Mora', 'valeria@gmail.com', '1234', '2025-01-17'),
('Kevin Diaz', 'kevin@gmail.com', '1234', '2025-01-18'),
('Camila Vega', 'camila@gmail.com', '1234', '2025-01-19');

-- =====================================================
-- Insert Habito
-- =====================================================
INSERT INTO Habito
(nombre, descripcion, estado, fecha_creacion, id_usuario)
VALUES
('Leer', 'Leer 30 minutos diarios', 'activo', '2025-02-01', 1),
('Ejercicio', 'Rutina física diaria', 'activo', '2025-02-01', 1),
('Meditar', 'Meditar 10 minutos', 'activo', '2025-02-02', 2),
('Estudiar SQL', 'Practicar bases de datos', 'activo', '2025-02-03', 3),
('Tomar agua', 'Consumir 2 litros de agua', 'activo', '2025-02-04', 4),
('Dormir temprano', 'Dormir antes de las 11', 'activo', '2025-02-04', 5),
('Correr', 'Correr 5km', 'activo', '2025-02-05', 6),
('Programar', 'Practicar programación', 'activo', '2025-02-05', 7),
('Escribir diario', 'Escribir reflexiones', 'activo', '2025-02-06', 8),
('Estudiar inglés', 'Practicar inglés', 'activo', '2025-02-06', 9),
('Ahorrar dinero', 'Guardar dinero semanalmente', 'activo', '2025-02-07', 10),
('Yoga', 'Rutina de yoga', 'activo', '2025-02-07', 2),
('Leer Biblia', 'Lectura espiritual', 'activo', '2025-02-08', 3),
('Practicar diseño', 'Diseño UI/UX', 'activo', '2025-02-08', 4),
('Aprender Python', 'Curso de Python', 'activo', '2025-02-09', 5),
('Ordenar cuarto', 'Mantener limpio el cuarto', 'activo', '2025-02-09', 6),
('Despertar temprano', 'Levantarse a las 6am', 'activo', '2025-02-10', 7),
('Practicar guitarra', 'Ensayar guitarra', 'activo', '2025-02-10', 8),
('Hacer tareas', 'Completar tareas universitarias', 'activo', '2025-02-11', 9),
('Caminar', 'Caminar 30 minutos', 'activo', '2025-02-11', 10);

-- =====================================================
-- Insert Meta
-- =====================================================
INSERT INTO Meta
(titulo, descripcion, fecha_inicio, fecha_fin, tipo, estado, id_usuario)
VALUES
('Mejorar disciplina', 'Cumplir hábitos diarios', '2025-03-01', '2025-03-31', 'mensual', 'en_progreso', 1),
('Aprender SQL', 'Dominar consultas SQL', '2025-03-01', '2025-03-30', 'mensual', 'en_progreso', 3),
('Mejorar salud', 'Mejorar condición física', '2025-03-01', '2025-04-01', 'mensual', 'pendiente', 6),
('Dormir mejor', 'Regular horarios de sueño', '2025-03-01', '2025-03-20', 'semanal', 'completada', 5),
('Aprender inglés', 'Aumentar vocabulario', '2025-03-05', '2025-04-05', 'mensual', 'en_progreso', 9),
('Ser más productivo', 'Mejorar productividad', '2025-03-01', '2025-03-31', 'mensual', 'en_progreso', 7),
('Leer más', 'Completar libros', '2025-03-01', '2025-03-25', 'mensual', 'pendiente', 1),
('Ahorrar dinero', 'Reducir gastos', '2025-03-01', '2025-04-01', 'mensual', 'en_progreso', 10),
('Mejorar espiritualidad', 'Orar y leer Biblia', '2025-03-01', '2025-03-31', 'mensual', 'en_progreso', 3),
('Aprender programación', 'Mejorar habilidades técnicas', '2025-03-01', '2025-04-01', 'mensual', 'en_progreso', 5);

-- =====================================================
-- Insert RegistroHabito
-- =====================================================
INSERT INTO RegistroHabito
(fecha, completado, id_habito)
VALUES
('2025-03-01', TRUE, 1),
('2025-03-02', TRUE, 1),
('2025-03-03', FALSE, 1),

('2025-03-01', TRUE, 2),
('2025-03-02', TRUE, 2),
('2025-03-03', TRUE, 2),

('2025-03-01', FALSE, 3),
('2025-03-02', TRUE, 3),
('2025-03-03', TRUE, 3),

('2025-03-01', TRUE, 4),
('2025-03-02', FALSE, 4),
('2025-03-03', TRUE, 4),

('2025-03-01', TRUE, 5),
('2025-03-02', TRUE, 5),
('2025-03-03', TRUE, 5),

('2025-03-01', FALSE, 6),
('2025-03-02', FALSE, 6),
('2025-03-03', TRUE, 6),

('2025-03-01', TRUE, 7),
('2025-03-02', TRUE, 7),
('2025-03-03', TRUE, 7),

('2025-03-01', TRUE, 8),
('2025-03-02', FALSE, 8),
('2025-03-03', FALSE, 8),

('2025-03-01', TRUE, 9),
('2025-03-02', TRUE, 9),
('2025-03-03', TRUE, 9),

('2025-03-01', FALSE, 10),
('2025-03-02', TRUE, 10),
('2025-03-03', TRUE, 10);