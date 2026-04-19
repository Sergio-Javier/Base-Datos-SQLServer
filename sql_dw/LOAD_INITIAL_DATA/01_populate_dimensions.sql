USE dw_resonancias;

TRUNCATE TABLE DIM_TIEMPO;
TRUNCATE TABLE DIM_PACIENTE;
TRUNCATE TABLE DIM_MOTIVO_CANCELACION;

-- Procedimiento para llenar la Dimensión de Tiempo
DELIMITER //

CREATE PROCEDURE PopulateDimTiempo(startDate DATE, endDate DATE)
BEGIN
    DECLARE currentDate DATE;
    SET currentDate = startDate;
    
    WHILE currentDate <= endDate DO
        INSERT INTO DIM_TIEMPO (
            id_tiempo,
            fecha,
            anio,
            mes,
            nombre_mes,
            dia_semana,
            nombre_dia,
            trimestre
        ) VALUES (
            REPLACE(currentDate, '-', ''), -- Formato ID: 20240101
            currentDate,
            YEAR(currentDate),
            MONTH(currentDate),
            CASE MONTH(currentDate)
                WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero' WHEN 3 THEN 'Marzo'
                WHEN 4 THEN 'Abril' WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio'
                WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto' WHEN 9 THEN 'Septiembre'
                WHEN 10 THEN 'Octubre' WHEN 11 THEN 'Noviembre' WHEN 12 THEN 'Diciembre'
            END,
            DAYOFWEEK(currentDate),
            CASE DAYOFWEEK(currentDate)
                WHEN 1 THEN 'Domingo' WHEN 2 THEN 'Lunes' WHEN 3 THEN 'Martes'
                WHEN 4 THEN 'Miércoles' WHEN 5 THEN 'Jueves' WHEN 6 THEN 'Viernes'
                WHEN 7 THEN 'Sábado'
            END,
            QUARTER(currentDate)
        );
        SET currentDate = DATE_ADD(currentDate, INTERVAL 1 DAY);
    END WHILE;
END //

DELIMITER ;

-- Ejecutamos para cubrir desde 2024 hasta finales de 2026
CALL PopulateDimTiempo('2024-01-01', '2026-12-31');

-- Borramos el procedimiento después de usarlo (Limpieza de ingeniería)
DROP PROCEDURE IF EXISTS PopulateDimTiempo;

-- DIM_PACIENTE
INSERT INTO DIM_PACIENTE (id_paciente_oltp, nombre_completo, sexo, rango_etario, obra_social)
SELECT 
    P.id_paciente,
    CONCAT(P.apellido, ', ', P.nombre) AS nombre_completo,
    P.sexo,
    -- Creamos una lógica de rango etario (Útil para Analytics)
    CASE 
        WHEN TIMESTAMPDIFF(YEAR, P.fecha_nacimiento, CURDATE()) < 18 THEN 'Niño/Adolescente'
        WHEN TIMESTAMPDIFF(YEAR, P.fecha_nacimiento, CURDATE()) BETWEEN 18 AND 60 THEN 'Adulto'
        ELSE 'Adulto Mayor'
    END AS rango_etario,
    OS.nombre AS obra_social
FROM clinica_resonancias.PACIENTE P
LEFT JOIN clinica_resonancias.PACIENTE_COBERTURA PC ON P.id_paciente = PC.id_paciente
LEFT JOIN clinica_resonancias.OBRA_SOCIAL OS ON PC.id_obra_social = OS.id_obra_social
WHERE PC.estado = 'Activo' OR PC.estado IS NULL;

-- DIM MOTIVO
INSERT INTO DIM_MOTIVO_CANCELACION (categoria, subcategoria, descripcion_motivo)
SELECT 
    C.nombre_categoria,
    S.nombre_subcategoria,
    M.descripcion
<<<<<<< HEAD
FROM clinica_resonancias.MOTIVO_CANCELACION M
INNER JOIN clinica_resonancias.SUBCATEGORIA_CANCELACION S ON M.id_subcategoria_cancelacion = S.id_subcategoria_cancelacion
INNER JOIN clinica_resonancias.CATEGORIA_CANCELACION C ON S.id_categoria_cancelacion = C.id_categoria_cancelacion;
=======
FROM MOTIVO_CANCELACION M
INNER JOIN SUBCATEGORIA_CANCELACION S ON M.id_subcategoria_cancelacion = S.id_subcategoria_cancelacion
INNER JOIN CATEGORIA_CANCELACION C ON S.id_categoria_cancelacion = C.id_categoria_cancelacion;
>>>>>>> 9113752625146710a1992c6893379f41e7d64ece
