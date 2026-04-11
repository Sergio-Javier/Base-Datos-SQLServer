-- POPULADO DE DIMENSION TIEMPO DEL AÑO 2025
/*
USE dw_resonancias;

DELIMITER //

CREATE PROCEDURE popular_tiempo()
BEGIN
    DECLARE fecha_inicio DATE DEFAULT '2025-01-01';
    DECLARE fecha_fin DATE DEFAULT '2025-12-31';
    DECLARE fecha_actual DATE;

    SET fecha_actual = fecha_inicio;

    WHILE fecha_actual <= fecha_fin DO
        INSERT IGNORE INTO DIM_TIEMPO (
            id_tiempo,
            fecha,
            anio,
            mes,
            dia,
            nombre_mes,
            dia_semana_nombre
        ) VALUES (
            -- Aquí creamos el formato YYYYMMDD multiplicando
            YEAR(fecha_actual) * 10000 + MONTH(fecha_actual) * 100 + DAY(fecha_actual),
            fecha_actual,
            YEAR(fecha_actual),
            MONTH(fecha_actual),
            DAY(fecha_actual),
            -- Usamos nombres en español
            CASE MONTH(fecha_actual)
                WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero' WHEN 3 THEN 'Marzo'
                WHEN 4 THEN 'Abril' WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio'
                WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto' WHEN 9 THEN 'Septiembre'
                WHEN 10 THEN 'Octubre' WHEN 11 THEN 'Noviembre' WHEN 12 THEN 'Diciembre'
            END,
            CASE WEEKDAY(fecha_actual)
                WHEN 0 THEN 'Lunes' WHEN 1 THEN 'Martes' WHEN 2 THEN 'Miércoles'
                WHEN 3 THEN 'Jueves' WHEN 4 THEN 'Viernes' WHEN 5 THEN 'Sábado'
                WHEN 6 THEN 'Domingo'
            END
        );
        SET fecha_actual = DATE_ADD(fecha_actual, INTERVAL 1 DAY);
    END WHILE;
END //

DELIMITER ;

-- Ejecutamos el procedimiento
CALL popular_tiempo();

-- Borramos el procedimiento después de usarlo para no ensuciar la base
DROP PROCEDURE popular_tiempo;
*/