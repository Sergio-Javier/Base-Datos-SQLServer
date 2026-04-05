-- Creación de la base de datos (si no existe)
CREATE DATABASE IF NOT EXISTS clinica_resonancias;
USE clinica_resonancias;

-- ============================================================================
-- 1. TABLAS INDEPENDIENTES (Sin Claves Foráneas)
-- ============================================================================

CREATE TABLE IF NOT EXISTS PACIENTE (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    sexo VARCHAR(20),
    telefono VARCHAR(50),
    email VARCHAR(100),
    domicilio VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS TIPO_COBERTURA (
    id_tipo_cobertura INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS OBRA_SOCIAL (
    id_obra_social INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    plan VARCHAR(100),
    numero_afiliado VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS SEDE (
    id_sede INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255),
    localidad VARCHAR(100),
    provincia VARCHAR(100),
    telefono VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS PROFESIONAL (
    id_profesional INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    matricula VARCHAR(50) UNIQUE NOT NULL,
    especialidad VARCHAR(100),
    estado VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS TIPO_ESTUDIO (
    id_tipo_estudio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    categoria VARCHAR(100),
    requiere_triaje VARCHAR(20), 
    usa_contraste VARCHAR(20)    
);

CREATE TABLE IF NOT EXISTS TIPO_PROTESIS (
    id_tipo_protesis INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    material VARCHAR(100),
    compatible_rm VARCHAR(20)    
);

-- NUEVA TABLA: Catálogo estandarizado de motivos de cancelación
CREATE TABLE IF NOT EXISTS MOTIVO_CANCELACION (
    id_motivo_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL,
    categoria_motivo VARCHAR(50) -- Ej: 'Bioseguridad', 'Paciente', 'Administrativo'
);

-- ============================================================================
-- 2. TABLAS DE PRIMER NIVEL DE DEPENDENCIA (Dependen de las independientes)
-- ============================================================================

CREATE TABLE IF NOT EXISTS PACIENTE_COBERTURA (
    id_paciente_cobertura INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_tipo_cobertura INT NOT NULL,
    id_obra_social INT NOT NULL,
    fecha_desde DATE,
    fecha_hasta DATE,
    estado VARCHAR(50),
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente) ON UPDATE CASCADE,
    FOREIGN KEY (id_tipo_cobertura) REFERENCES TIPO_COBERTURA(id_tipo_cobertura) ON UPDATE CASCADE,
    FOREIGN KEY (id_obra_social) REFERENCES OBRA_SOCIAL(id_obra_social) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS PROFESIONAL_SEDE (
    id_profesional_sede INT AUTO_INCREMENT PRIMARY KEY,
    id_profesional INT NOT NULL,
    id_sede INT NOT NULL,
    fecha_desde DATE,
    fecha_hasta DATE,
    FOREIGN KEY (id_profesional) REFERENCES PROFESIONAL(id_profesional) ON UPDATE CASCADE,
    FOREIGN KEY (id_sede) REFERENCES SEDE(id_sede) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS EQUIPO (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    id_sede INT NOT NULL,
    nombre_equipo VARCHAR(100) NOT NULL,
    tipo_equipo VARCHAR(100),
    modelo VARCHAR(100),
    estado VARCHAR(50),
    FOREIGN KEY (id_sede) REFERENCES SEDE(id_sede) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS PACIENTE_PROTESIS (
    id_paciente_protesis INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_tipo_protesis INT NOT NULL,
    ubicacion_anatomica VARCHAR(150),
    fecha_implante DATE,
    fabricante VARCHAR(100),
    modelo VARCHAR(100),
    observaciones TEXT,
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente) ON UPDATE CASCADE,
    FOREIGN KEY (id_tipo_protesis) REFERENCES TIPO_PROTESIS(id_tipo_protesis) ON UPDATE CASCADE
);

-- ============================================================================
-- 3. TABLAS DE SEGUNDO NIVEL (Transaccionales Principales)
-- ============================================================================

CREATE TABLE IF NOT EXISTS TURNO (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_sede INT NOT NULL,
    id_tipo_estudio INT NOT NULL,
    id_profesional INT NOT NULL,
    id_equipo INT NOT NULL,
    id_motivo_cancelacion INT NULL, -- FK Agregada. Permite NULL porque no todos se cancelan.
    fecha_hora_turno DATETIME NOT NULL,
    estado_turno VARCHAR(50), 
    fecha_solicitud DATE,
    canal_solicitud VARCHAR(50),
    -- Campo observaciones eliminado
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente) ON UPDATE CASCADE,
    FOREIGN KEY (id_sede) REFERENCES SEDE(id_sede) ON UPDATE CASCADE,
    FOREIGN KEY (id_tipo_estudio) REFERENCES TIPO_ESTUDIO(id_tipo_estudio) ON UPDATE CASCADE,
    FOREIGN KEY (id_profesional) REFERENCES PROFESIONAL(id_profesional) ON UPDATE CASCADE,
    FOREIGN KEY (id_equipo) REFERENCES EQUIPO(id_equipo) ON UPDATE CASCADE,
    FOREIGN KEY (id_motivo_cancelacion) REFERENCES MOTIVO_CANCELACION(id_motivo_cancelacion) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS EVIDENCIA_ADJUNTA (
    id_evidencia INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente_protesis INT NOT NULL,
    tipo_documento VARCHAR(100),
    nombre_archivo VARCHAR(255),
    url_archivo VARCHAR(255),
    fecha_carga DATE,
    validado VARCHAR(20),
    FOREIGN KEY (id_paciente_protesis) REFERENCES PACIENTE_PROTESIS(id_paciente_protesis) ON UPDATE CASCADE
);

-- ============================================================================
-- 4. TABLAS DE TERCER Y CUARTO NIVEL (Resultados y Triaje)
-- ============================================================================

CREATE TABLE IF NOT EXISTS TRIAJE_BIOSEGURIDAD (
    id_triaje INT AUTO_INCREMENT PRIMARY KEY,
    id_turno INT NOT NULL,
    fecha_triaje DATE,
    marcapasos VARCHAR(20),
    protesis_metalica VARCHAR(20),
    clips_aneurisma VARCHAR(20),
    implante_coclear VARCHAR(20),
    claustrofobia VARCHAR(20),
    apto_resonancia VARCHAR(20),
    observaciones TEXT, 
    FOREIGN KEY (id_turno) REFERENCES TURNO(id_turno) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS ESTUDIO (
    id_estudio INT AUTO_INCREMENT PRIMARY KEY,
    id_turno INT NOT NULL,
    fecha_estudio DATE,
    estado_estudio VARCHAR(50),
    requiere_contraste VARCHAR(20),
    observaciones TEXT,
    FOREIGN KEY (id_turno) REFERENCES TURNO(id_turno) ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS RESULTADO (
    id_resultado INT AUTO_INCREMENT PRIMARY KEY,
    id_estudio INT NOT NULL,
    fecha_resultado DATE,
    conclusion TEXT,
    informe TEXT,
    url_informe VARCHAR(255),
    FOREIGN KEY (id_estudio) REFERENCES ESTUDIO(id_estudio) ON UPDATE CASCADE
);
