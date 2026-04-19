CREATE DATABASE IF NOT EXISTS dw_resonancias;
USE dw_resonancias;

-- Dimensión Tiempo: Crucial para análisis de estacionalidad
CREATE TABLE IF NOT EXISTS DIM_TIEMPO (
    id_tiempo INT PRIMARY KEY, -- Formato YYYYMMDD
    fecha DATE NOT NULL,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20),
    dia_semana INT,
    nombre_dia VARCHAR(20),
    trimestre INT
);

-- Dimensión Paciente: Para segmentación demográfica
CREATE TABLE IF NOT EXISTS DIM_PACIENTE (
    id_paciente_sk INT AUTO_INCREMENT PRIMARY KEY, -- Surrogate Key (Mejor práctica)
    id_paciente_oltp INT, -- ID de origen para trazabilidad
    nombre_completo VARCHAR(255),
    sexo VARCHAR(20),
    rango_etario VARCHAR(50),
    obra_social VARCHAR(100)
);

-- Dimensión Motivo: Para el Pareto de cancelaciones
CREATE TABLE IF NOT EXISTS DIM_MOTIVO_CANCELACION (
    id_motivo_sk INT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(100),
    subcategoria VARCHAR(150),
    descripcion_motivo VARCHAR(255)
);

-- TABLA DE HECHOS CANCELACIONES

CREATE TABLE IF NOT EXISTS FACT_CANCELACIONES (
    id_fact_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    id_tiempo INT,
    id_paciente_sk INT,
    id_motivo_sk INT,
    id_profesional INT,
    -- Métricas (Hechos)
    cantidad_turnos_cancelados INT DEFAULT 1,
    conteo_pacientes_afectados INT DEFAULT 1, -- Para distinguir si un paciente canceló varias veces
    perdida_oportunidad_ars DECIMAL(12,2), -- Basado en el costo del estudio fallido
    
    CONSTRAINT FK_FACT_CANC_TIEMPO FOREIGN KEY (id_tiempo) REFERENCES DIM_TIEMPO(id_tiempo),
    CONSTRAINT FK_FACT_CANC_PACIENTE FOREIGN KEY (id_paciente_sk) REFERENCES DIM_PACIENTE(id_paciente_sk),
    CONSTRAINT FK_FACT_CANC_MOTIVO FOREIGN KEY (id_motivo_sk) REFERENCES DIM_MOTIVO_CANCELACION(id_motivo_sk)
);


-- TABLA DE HECHO FINANZAS

CREATE TABLE IF NOT EXISTS FACT_FINANZAS (
    id_fact_finanzas INT AUTO_INCREMENT PRIMARY KEY,
    id_tiempo INT,
    id_paciente_sk INT,
    id_estudio_oltp INT,
    id_medio_pago INT,
    -- Métricas (Hechos)
    monto_bruto DECIMAL(12,2),
    monto_cobertura_os DECIMAL(12,2),
    monto_neto_paciente DECIMAL(12,2),
    utilidad_estudio DECIMAL(12,2),
    conteo_facturas INT DEFAULT 1,
    conteo_estudios_realizados INT DEFAULT 1,
    
    CONSTRAINT FK_FACT_FIN_TIEMPO FOREIGN KEY (id_tiempo) REFERENCES DIM_TIEMPO(id_tiempo),
    CONSTRAINT FK_FACT_FIN_PACIENTE FOREIGN KEY (id_paciente_sk) REFERENCES DIM_PACIENTE(id_paciente_sk)
);