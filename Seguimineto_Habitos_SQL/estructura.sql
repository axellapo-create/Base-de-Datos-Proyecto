CREATE DATABASE IF NOT EXISTS HabitTrackPro;
USE HabitTrackPro;

-- =====================================================
-- TABLA: Usuario
-- =====================================================

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    fecha_registro DATE NOT NULL
);

-- =====================================================
-- TABLA: Habito
-- =====================================================

CREATE TABLE Habito (
    id_habito INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    fecha_creacion DATE NOT NULL,

    id_usuario INT NOT NULL,

    CONSTRAINT fk_habito_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: FrecuenciaHabito
-- =====================================================

CREATE TABLE FrecuenciaHabito (
    id_frecuencia INT AUTO_INCREMENT PRIMARY KEY,

    dia_semana ENUM(
        'Lunes',
        'Martes',
        'Miercoles',
        'Jueves',
        'Viernes',
        'Sabado',
        'Domingo'
    ) NOT NULL,

    id_habito INT NOT NULL,

    CONSTRAINT fk_frecuencia_habito
        FOREIGN KEY (id_habito)
        REFERENCES Habito(id_habito)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: RegistroHabito
-- =====================================================

CREATE TABLE RegistroHabito (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,

    fecha DATE NOT NULL,
    completado BOOLEAN NOT NULL DEFAULT FALSE,

    id_habito INT NOT NULL,

    CONSTRAINT uq_habito_fecha
        UNIQUE(id_habito, fecha),

    CONSTRAINT fk_registro_habito
        FOREIGN KEY (id_habito)
        REFERENCES Habito(id_habito)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: Meta
-- =====================================================

CREATE TABLE Meta (
    id_meta INT AUTO_INCREMENT PRIMARY KEY,

    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT,

    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,

    tipo ENUM(
        'semanal',
        'mensual',
        'personalizada'
    ) NOT NULL,

    estado ENUM(
        'pendiente',
        'en_progreso',
        'completada'
    ) DEFAULT 'pendiente',

    id_usuario INT NOT NULL,

    CONSTRAINT fk_meta_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: MetaHabito
-- =====================================================

CREATE TABLE MetaHabito (

    id_meta INT NOT NULL,
    id_habito INT NOT NULL,

    PRIMARY KEY (id_meta, id_habito),

    CONSTRAINT fk_metahabito_meta
        FOREIGN KEY (id_meta)
        REFERENCES Meta(id_meta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_metahabito_habito
        FOREIGN KEY (id_habito)
        REFERENCES Habito(id_habito)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: ProgresoMeta
-- =====================================================

CREATE TABLE ProgresoMeta (

    id_meta INT PRIMARY KEY,

    porcentaje DECIMAL(5,2) DEFAULT 0.00,
    ultima_actualizacion DATETIME,

    CONSTRAINT fk_progreso_meta
        FOREIGN KEY (id_meta)
        REFERENCES Meta(id_meta)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: Evento
-- =====================================================

CREATE TABLE Evento (

    id_evento INT AUTO_INCREMENT PRIMARY KEY,

    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT,
    fecha DATETIME NOT NULL,

    tipo ENUM(
        'personal',
        'trabajo',
        'estudio',
        'otro'
    ) DEFAULT 'personal',

    id_usuario INT NOT NULL,

    CONSTRAINT fk_evento_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: ReglaPersonal
-- =====================================================

CREATE TABLE ReglaPersonal (

    id_regla INT AUTO_INCREMENT PRIMARY KEY,

    contenido TEXT NOT NULL,

    tipo ENUM(
        'regla',
        'motivacion'
    ) NOT NULL,

    fecha_creacion DATE NOT NULL,

    id_usuario INT NOT NULL,

    CONSTRAINT fk_regla_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: NivelUsuario
-- =====================================================

CREATE TABLE NivelUsuario (

    id_usuario INT PRIMARY KEY,

    nivel INT DEFAULT 1,
    experiencia INT DEFAULT 0,

    CONSTRAINT fk_nivel_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLA: LogExperiencia
-- =====================================================

CREATE TABLE LogExperiencia (

    id_log INT AUTO_INCREMENT PRIMARY KEY,

    puntos INT NOT NULL,
    motivo VARCHAR(100) NOT NULL,
    fecha DATETIME NOT NULL,

    id_usuario INT NOT NULL,

    CONSTRAINT fk_log_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
