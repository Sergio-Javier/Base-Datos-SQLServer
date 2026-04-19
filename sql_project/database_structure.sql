-- =========================================
-- CREACION DE BASE DE DATOS
-- =========================================
CREATE DATABASE IF NOT EXISTS clinica_resonancias;
USE clinica_resonancias;

-- =========================================
-- TABLAS DE PRIMER NIVEL (INDEPENDIENTES)
-- =========================================

CREATE TABLE IF NOT EXISTS PACIENTE (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NULL,
    sexo VARCHAR(20) NULL,
    telefono VARCHAR(50) NULL,
    email VARCHAR(100) NULL,
    domicilio VARCHAR(255) NULL
);

CREATE TABLE IF NOT EXISTS OBRA_SOCIAL (
    id_obra_social INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    plan VARCHAR(100) NULL,
    numero_afiliado VARCHAR(50) NULL
);

CREATE TABLE IF NOT EXISTS PROFESIONAL (
    id_profesional INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    matricula VARCHAR(50) NOT NULL UNIQUE,
    especialidad VARCHAR(100) NULL,
    estado VARCHAR(50) NULL
);

CREATE TABLE IF NOT EXISTS CATEGORIA_CANCELACION (
    id_categoria_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS TIPO_PROTESIS (
    id_tipo_protesis INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    material VARCHAR(100) NULL,
    compatible_rm BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS MEDIO_PAGO (
    id_medio_pago INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

-- =========================================
-- TABLAS DE SEGUNDO NIVEL (DEPENDIENTES)
-- =========================================

-- SUBCATEGORIA_CANCELACION
CREATE TABLE IF NOT EXISTS SUBCATEGORIA_CANCELACION (
    id_subcategoria_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria_cancelacion INT NOT NULL,
    nombre_subcategoria VARCHAR(150) NOT NULL,
    CONSTRAINT FK_SUBCATEGORIA_CATEGORIA
        FOREIGN KEY (id_categoria_cancelacion) 
        REFERENCES CATEGORIA_CANCELACION(id_categoria_cancelacion)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS PACIENTE_COBERTURA (
    id_paciente_cobertura INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_obra_social INT NOT NULL,
    fecha_desde DATE NULL,
    fecha_hasta DATE NULL,
    estado VARCHAR(50) NULL,
    CONSTRAINT FK_PACIENTE_COBERTURA_PACIENTE
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT FK_PACIENTE_COBERTURA_OBRA_SOCIAL
        FOREIGN KEY (id_obra_social) REFERENCES OBRA_SOCIAL(id_obra_social)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS MOTIVO_CANCELACION (
    id_motivo_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    id_subcategoria_cancelacion INT NOT NULL, -- Modificado para jerarquía
    descripcion VARCHAR(255) NOT NULL,
    CONSTRAINT FK_MOTIVO_CANCELACION_SUBCATEGORIA
        FOREIGN KEY (id_subcategoria_cancelacion) 
        REFERENCES SUBCATEGORIA_CANCELACION(id_subcategoria_cancelacion)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS PACIENTE_PROTESIS (
    id_paciente_protesis INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_tipo_protesis INT NOT NULL,
    ubicacion_anatomica VARCHAR(150) NULL,
    fecha_implante DATE NULL,
    fabricante VARCHAR(100) NULL,
    modelo VARCHAR(100) NULL,
    observaciones TEXT NULL,
    CONSTRAINT FK_PACIENTE_PROTESIS_PACIENTE
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT FK_PACIENTE_PROTESIS_TIPO_PROTESIS
        FOREIGN KEY (id_tipo_protesis) REFERENCES TIPO_PROTESIS(id_tipo_protesis)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- =========================================
-- TABLAS TRANSACCIONALES PRINCIPALES
-- =========================================

CREATE TABLE IF NOT EXISTS TURNO (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_profesional INT NOT NULL,
    id_motivo_cancelacion INT NULL,
    fecha_turno DATE NOT NULL,
    estado_turno VARCHAR(50) NOT NULL,
    fecha_solicitud DATE NULL,
    canal_solicitud VARCHAR(50) NULL,
    observaciones TEXT NULL,
    CONSTRAINT FK_TURNO_PACIENTE
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT FK_TURNO_PROFESIONAL
        FOREIGN KEY (id_profesional) REFERENCES PROFESIONAL(id_profesional)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT FK_TURNO_MOTIVO_CANCELACION
        FOREIGN KEY (id_motivo_cancelacion) REFERENCES MOTIVO_CANCELACION(id_motivo_cancelacion)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS TRIAJE_BIOSEGURIDAD (
    id_triaje INT AUTO_INCREMENT PRIMARY KEY,
    id_turno INT NOT NULL,
    fecha_triaje DATE NULL,
    marcapasos BOOLEAN DEFAULT FALSE NULL,
    protesis_metalica BOOLEAN DEFAULT FALSE NULL,
    clips_aneurisma BOOLEAN DEFAULT FALSE NULL,
    implante_coclear BOOLEAN DEFAULT FALSE NULL,
    claustrofobia BOOLEAN DEFAULT FALSE NULL,
    apto_resonancia BOOLEAN DEFAULT FALSE NULL,
    observaciones TEXT NULL,
    CONSTRAINT FK_TRIAJE_BIOSEGURIDAD_TURNO
        FOREIGN KEY (id_turno) REFERENCES TURNO(id_turno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ESTUDIO (
    id_estudio INT AUTO_INCREMENT PRIMARY KEY,
    id_turno INT NOT NULL,
    concepto_general VARCHAR(150) NOT NULL,
    tipo_estudio VARCHAR(100) NOT NULL,
    requiere_triaje BOOLEAN NOT NULL,
    usa_contraste BOOLEAN NOT NULL,
    costo_total_estudio DECIMAL(12,2) NOT NULL,
    fecha_estudio DATE NULL,
    estado_estudio VARCHAR(50) NULL,
    observaciones TEXT NULL,
    CONSTRAINT FK_ESTUDIO_TURNO
        FOREIGN KEY (id_turno) REFERENCES TURNO(id_turno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS RESULTADO (
    id_resultado INT AUTO_INCREMENT PRIMARY KEY,
    id_estudio INT NOT NULL,
    fecha_resultado DATE NULL,
    conclusion TEXT NULL,
    informe TEXT NULL,
    url_informe VARCHAR(255) NULL,
    CONSTRAINT FK_RESULTADO_ESTUDIO
        FOREIGN KEY (id_estudio) REFERENCES ESTUDIO(id_estudio)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS FACTURACION (
    id_facturacion INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_estudio INT NOT NULL,
    id_medio_pago INT NOT NULL,
    fecha_facturacion DATE NULL,
    monto_cobertura DECIMAL(12,2) NULL,
    monto_total DECIMAL(12,2) NOT NULL,
    estado_pago VARCHAR(50) NULL,
    numero_comprobante VARCHAR(50) NULL,
    CONSTRAINT FK_FACTURACION_PACIENTE
        FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT FK_FACTURACION_ESTUDIO
        FOREIGN KEY (id_estudio) REFERENCES ESTUDIO(id_estudio)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT FK_FACTURACION_MEDIO_PAGO
        FOREIGN KEY (id_medio_pago) REFERENCES MEDIO_PAGO(id_medio_pago)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS DETALLE_FACTURACION (
    id_detalle_facturacion INT AUTO_INCREMENT PRIMARY KEY,
    id_facturacion INT NOT NULL,
    concepto VARCHAR(150) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,
    descuento DECIMAL(12,2) NULL,
    importe DECIMAL(12,2) NOT NULL,
    fecha_desde DATE NULL,
    fecha_hasta DATE NULL,
    CONSTRAINT FK_DETALLE_FACTURACION_FACTURACION
        FOREIGN KEY (id_facturacion) REFERENCES FACTURACION(id_facturacion)
        ON UPDATE CASCADE ON DELETE CASCADE
);
