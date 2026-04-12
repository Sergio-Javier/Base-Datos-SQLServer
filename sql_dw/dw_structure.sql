-- sql_dw/dw_structure.sql

CREATE DATABASE IF NOT EXISTS dw_resonancias;
USE dw_resonancias;

-- Dimensión Tiempo: Vital para ver tendencias por mes, año o día de la semana.
CREATE TABLE IF NOT EXISTS DIM_TIEMPO (
    id_tiempo INT PRIMARY KEY, -- Sin AUTO_INCREMENT
    fecha DATE NOT NULL UNIQUE,
    anio INT NOT NULL,
    mes INT NOT NULL,
    dia INT NOT NULL,
    nombre_mes VARCHAR(15),
    dia_semana_nombre VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS DIM_PACIENTE (
    id_paciente_dw INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente_oltp INT, -- Referencia a la base original
    nombre_completo VARCHAR(200),
    edad_rango VARCHAR(50), -- Ej: '20-30', '31-40' (Calculado en el ETL)
    sexo VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS DIM_SEDE (
    id_sede_dw INT AUTO_INCREMENT PRIMARY KEY,
    id_sede_oltp INT,
    nombre_sede VARCHAR(100),
    localidad VARCHAR(100)
);

-- Dimensión de Motivos: Ahora incluye la jerarquía completa
CREATE TABLE IF NOT EXISTS DIM_MOTIVO (
    id_motivo_dw INT AUTO_INCREMENT PRIMARY KEY,
    id_motivo_oltp INT,
    categoria VARCHAR(100),    -- Ej: 'Bioseguridad', 'Paciente', 'Administrativo'
    subcategoria VARCHAR(100), -- Ej: 'Marcapasos', 'Claustrofobia', 'Error administrativo'
    descripcion VARCHAR(255)   -- Detalle específico
);

-- Dimensión Obra Social: Para ver qué coberturas generan más cancelaciones o ingresos
CREATE TABLE IF NOT EXISTS DIM_COBERTURA (
    id_cobertura_dw INT AUTO_INCREMENT PRIMARY KEY,
    id_obra_social_oltp INT,
    nombre_isapre_os VARCHAR(100),
    plan_nombre VARCHAR(100)
);

-- Tabla de Hechos: Aquí se almacenan los eventos de cancelación o ingreso
CREATE TABLE IF NOT EXISTS FACT_CANCELACIONES (
    id_fact_cancelacion INT AUTO_INCREMENT PRIMARY KEY,
    id_tiempo INT,
    id_paciente INT,
    id_sede INT,
    id_motivo INT,
    
    -- Indicadores de Bioseguridad / Triaje (Flags)
    fallo_triaje BOOLEAN,          -- ¿Fue cancelado en la etapa de triaje?
    causa_implante BOOLEAN,        -- Marcapasos, clips, etc.
    causa_fisiologica BOOLEAN,     -- Vómitos, indisposición física.
    causa_psicologica BOOLEAN,     -- Claustrofobia, ansiedad.
    
    -- Métricas
    cantidad_cancelaciones INT DEFAULT 1,
    minutos_perdidos_equipo INT,   -- Tiempo que el resonador quedó ocioso
    
    FOREIGN KEY (id_tiempo) REFERENCES DIM_TIEMPO(id_tiempo),
    FOREIGN KEY (id_paciente) REFERENCES DIM_PACIENTE(id_paciente_dw),
    FOREIGN KEY (id_sede) REFERENCES DIM_SEDE(id_sede_dw),
    FOREIGN KEY (id_motivo) REFERENCES DIM_MOTIVO(id_motivo_dw)
);

-- Tabla de Hechos para Ingresos: Para analizar ingresos por sede, motivo, etc.
CREATE TABLE IF NOT EXISTS FACT_FINANZAS (
    id_fact_finanzas INT AUTO_INCREMENT PRIMARY KEY,
    id_tiempo INT,
    id_paciente INT,
    id_sede INT,
    id_cobertura INT, -- Relación con la obra social
    id_motivo INT,    -- Para vincular la pérdida con la causa de cancelación
    
    -- Métricas de Ingreso
    monto_facturado_bruto DECIMAL(15,2), 
    
    -- Métricas de Costo
    costo_insumos DECIMAL(15,2),
    costo_honorarios DECIMAL(15,2),
    costo_total_operativo DECIMAL(15,2), -- Suma de insumos + honorarios
    
    -- Métricas de Pérdida y Margen
    monto_perdido_cancelacion DECIMAL(15,2), -- Lo que se dejó de cobrar
    margen_neto_estimado DECIMAL(15,2),      -- $$monto\_facturado - costo\_total$$
    
    FOREIGN KEY (id_tiempo) REFERENCES DIM_TIEMPO(id_tiempo),
    FOREIGN KEY (id_paciente) REFERENCES DIM_PACIENTE(id_paciente_dw),
    FOREIGN KEY (id_sede) REFERENCES DIM_SEDE(id_sede_dw),
    FOREIGN KEY (id_cobertura) REFERENCES DIM_COBERTURA(id_cobertura_dw),
    FOREIGN KEY (id_motivo) REFERENCES DIM_MOTIVO(id_motivo_dw)
);