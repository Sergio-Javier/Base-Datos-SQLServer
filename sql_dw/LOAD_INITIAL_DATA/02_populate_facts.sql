USE dw_resonancias;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE FACT_CANCELACIONES;
TRUNCATE TABLE FACT_FINANZAS;
SET FOREIGN_KEY_CHECKS = 1;

-- Llenamos la tabla de hechos de cancelaciones con la información de las tablas relacionadas
INSERT INTO FACT_CANCELACIONES (
    id_tiempo, 
    id_paciente_sk, 
    id_motivo_sk, 
    id_profesional, 
    cantidad_turnos_cancelados, 
    conteo_pacientes_afectados, 
    perdida_oportunidad_ars
)
SELECT 
    REPLACE(T.fecha_turno, '-', '') AS id_tiempo,
    DP.id_paciente_sk,
    DM.id_motivo_sk,
    T.id_profesional,
    1 AS cantidad_turnos_cancelados,
    1 AS conteo_pacientes_afectados,
    COALESCE(E.costo_total_estudio, 40000.00) AS perdida_oportunidad_ars 
FROM clinica_resonancias.TURNO T
INNER JOIN dw_resonancias.DIM_PACIENTE DP ON T.id_paciente = DP.id_paciente_oltp
INNER JOIN clinica_resonancias.MOTIVO_CANCELACION MC ON T.id_motivo_cancelacion = MC.id_motivo_cancelacion
INNER JOIN dw_resonancias.DIM_MOTIVO_CANCELACION DM ON MC.descripcion = DM.descripcion_motivo
LEFT JOIN clinica_resonancias.ESTUDIO E ON T.id_turno = E.id_turno
WHERE T.estado_turno = 'CANCELADO';


-- Llenamos la tabla de hechos de finanzas con la información de las tablas relacionadas
INSERT INTO FACT_FINANZAS (
    id_tiempo, 
    id_paciente_sk, 
    id_estudio_oltp, 
    id_medio_pago, 
    monto_bruto, 
    monto_cobertura_os, 
    monto_neto_paciente, 
    utilidad_estudio,
    conteo_facturas,
    conteo_estudios_realizados
)
SELECT 
    REPLACE(F.fecha_facturacion, '-', '') AS id_tiempo,
    DP.id_paciente_sk,
    E.id_estudio,
    F.id_medio_pago,
    F.monto_total AS monto_bruto,
    F.monto_cobertura AS monto_cobertura_os,
    (F.monto_total - IFNULL(F.monto_cobertura, 0)) AS monto_neto_paciente,
    (F.monto_total * 0.7) AS utilidad_estudio, 
    1 AS conteo_facturas,
    1 AS conteo_estudios_realizados
FROM clinica_resonancias.FACTURACION F
INNER JOIN clinica_resonancias.ESTUDIO E ON F.id_estudio = E.id_estudio
INNER JOIN dw_resonancias.DIM_PACIENTE DP ON F.id_paciente = DP.id_paciente_oltp;

