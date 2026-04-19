USE clinica_resonancias;

-- PRIMER NIVEL

-- PACIENTE
USE clinica_resonancias;

INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES
('20111222', 'Sergio', 'Javier', '1985-05-12', 'Masculino', '1144556677', 'sergio.javier@mail.com', 'Av. Corrientes 1234, CABA'),
('30222333', 'Maria', 'Garcia', '1990-08-25', 'Femenino', '1155667788', 'maria.garcia@mail.com', 'Calle Falsa 123, Lanús'),
('25333444', 'Juan', 'Perez', '1978-03-15', 'Masculino', '1166778899', 'juan.perez@mail.com', 'Belgrano 456, Quilmes'),
('40444555', 'Ana', 'Martinez', '2002-11-02', 'Femenino', '1122334455', 'ana.martinez@mail.com', 'Rivadavia 789, Ramos Mejía'),
('35555666', 'Luis', 'Rodriguez', '1995-01-20', 'Masculino', '1133445566', 'luis.rodriguez@mail.com', 'San Martin 101, Avellaneda'),
('28666777', 'Laura', 'Lopez', '1982-06-30', 'Femenino', '1177889900', 'laura.lopez@mail.com', 'Maipú 202, Vicente López'),
('32777888', 'Carlos', 'Gomez', '1988-09-12', 'Masculino', '1188990011', 'carlos.gomez@mail.com', 'Pueyrredón 303, Martínez'),
('42888999', 'Elena', 'Sanchez', '2005-04-18', 'Femenino', '1199001122', 'elena.sanchez@mail.com', 'Santa Fe 404, Palermo'),
('22999000', 'Pedro', 'Diaz', '1975-12-05', 'Masculino', '1100112233', 'pedro.diaz@mail.com', 'Cordoba 505, Recoleta'),
('38000111', 'Sofia', 'Torres', '1998-07-22', 'Femenino', '1144559900', 'sofia.torres@mail.com', 'Las Heras 606, San Isidro'),
('31111222', 'Jorge', 'Ramirez', '1986-10-10', 'Masculino', '1122336677', 'jorge.ramirez@mail.com', 'Mitre 707, Lomas de Zamora'),
('41222333', 'Lucia', 'Alvarez', '2003-02-28', 'Femenino', '1133447788', 'lucia.alvarez@mail.com', 'Yrigoyen 808, Banfield'),
('27333444', 'Ricardo', 'Romero', '1980-05-15', 'Masculino', '1144558899', 'ricardo.romero@mail.com', 'Alsina 909, Burzaco'),
('36444555', 'Marta', 'Vazquez', '1996-03-14', 'Femenino', '1155669900', 'marta.vazquez@mail.com', 'Garibaldi 1010, Temperley'),
('33555666', 'Diego', 'Castro', '1992-12-01', 'Masculino', '1166770011', 'diego.castro@mail.com', 'Brandsen 1111, La Plata'),
('43666777', 'Paula', 'Ortiz', '2006-08-09', 'Femenino', '1177881122', 'paula.ortiz@mail.com', 'Calle 7 1212, La Plata'),
('24777888', 'Gabriel', 'Blanco', '1976-11-20', 'Masculino', '1188992233', 'gabriel.blanco@mail.com', 'Moreno 1313, Morón'),
('37888999', 'Florencia', 'Mendez', '1997-06-17', 'Femenino', '1199003344', 'florencia.mendez@mail.com', 'Gaona 1414, Haedo'),
('26999000', 'Hugo', 'Guzman', '1979-09-05', 'Masculino', '1100114455', 'hugo.guzman@mail.com', 'Rosales 1515, Olivos'),
('39000111', 'Valeria', 'Soto', '2000-10-12', 'Femenino', '1111225566', 'valeria.soto@mail.com', 'Paraná 1616, Florida'),
('30123456', 'Andres', 'Villalba', '1984-04-14', 'Masculino', '1122336611', 'andres.v@mail.com', 'Alvear 100, Martinez'),
('31234567', 'Claudia', 'Ruiz', '1986-02-11', 'Femenino', '1133447722', 'claudia.r@mail.com', 'Lima 200, CABA'),
('32345678', 'Federico', 'Sosa', '1988-12-24', 'Masculino', '1144558833', 'fede.sosa@mail.com', 'Salta 300, Constitución'),
('33456789', 'Natalia', 'Gimenez', '1991-05-30', 'Femenino', '1155669944', 'naty.g@mail.com', 'Jujuy 400, San Cristobal'),
('34567890', 'Marcos', 'Rios', '1993-01-15', 'Masculino', '1166770055', 'marcos.r@mail.com', 'Mendoza 500, Belgrano'),
('35678901', 'Daniela', 'Ibañez', '1995-11-08', 'Femenino', '1177881166', 'daniela.i@mail.com', 'Juramento 600, Nuñez'),
('36789012', 'Javier', 'Acosta', '1996-09-19', 'Masculino', '1188992277', 'javier.a@mail.com', 'Cramer 700, Colegiales'),
('37890123', 'Beatriz', 'Luna', '1997-07-04', 'Femenino', '1199003388', 'bea.luna@mail.com', 'Conesa 800, Belgrano'),
('38901234', 'Raul', 'Cardozo', '1998-05-25', 'Masculino', '1100114499', 'raul.c@mail.com', 'Zapiola 900, Palermo'),
('39012345', 'Silvia', 'Toledo', '1999-03-12', 'Femenino', '1111225500', 'silvia.t@mail.com', 'Gorriti 1000, Palermo'),
('40123456', 'Oscar', 'Duarte', '2001-01-20', 'Masculino', '1122336611', 'oscar.d@mail.com', 'Thames 1100, Villa Crespo'),
('41234567', 'Romina', 'Bustos', '2002-12-05', 'Femenino', '1133447722', 'romi.b@mail.com', 'Serrano 1200, Palermo'),
('42345678', 'Enrique', 'Paz', '2004-10-15', 'Masculino', '1144558833', 'enrique.p@mail.com', 'Malabia 1300, Palermo'),
('43456789', 'Gisela', 'Correa', '2005-08-30', 'Femenino', '1155669944', 'gisela.c@mail.com', 'Scalabrini 1400, Palermo'),
('44567890', 'Ramon', 'Valdez', '2006-06-14', 'Masculino', '1166770055', 'ramon.v@mail.com', 'Canning 1500, Villa Crespo'),
('45678901', 'Monica', 'Figueroa', '2007-04-01', 'Femenino', '1177881166', 'monica.f@mail.com', 'Araoz 1600, Palermo'),
('46789012', 'Sebastian', 'Caceres', '2008-02-18', 'Masculino', '1188992277', 'seba.c@mail.com', 'Julian Alvarez 1700, Palermo'),
('47890123', 'Lorena', 'Zarate', '2009-01-10', 'Femenino', '1199003388', 'lorena.z@mail.com', 'Lavalle 1800, CABA'),
('48901234', 'Fabian', 'Miranda', '2010-11-20', 'Masculino', '1100114499', 'fabian.m@mail.com', 'Tucuman 1900, CABA'),
('49012345', 'Adriana', 'Vega', '2011-09-05', 'Femenino', '1111225500', 'adriana.v@mail.com', 'Viamonte 2000, CABA'),
('20123456', 'Claudio', 'Navarro', '1970-07-12', 'Masculino', '1122336611', 'claudio.n@mail.com', 'Maipu 2100, Vicente Lopez'),
('21234567', 'Estela', 'Suarez', '1972-05-30', 'Femenino', '1133447722', 'estela.s@mail.com', 'Libertador 2200, Olivos'),
('22345678', 'Mariano', 'Ledesma', '1974-03-15', 'Masculino', '1144558833', 'mariano.l@mail.com', 'Uzual 2300, Martinez'),
('23456789', 'Graciela', 'Herrera', '1976-01-01', 'Femenino', '1155669944', 'graciela.h@mail.com', 'Rawson 2400, La Lucila'),
('24567890', 'Victor', 'Aguirre', '1977-11-20', 'Masculino', '1166770055', 'victor.a@mail.com', 'Roma 2500, Olivos'),
('25678901', 'Alicia', 'Pereyra', '1979-09-05', 'Femenino', '1177881166', 'alicia.p@mail.com', 'Debenedetti 2600, Florida'),
('26789012', 'Ruben', 'Bravo', '1981-07-10', 'Masculino', '1188992277', 'ruben.b@mail.com', 'Parana 2700, Olivos'),
('27890123', 'Mirta', 'Benitez', '1983-05-25', 'Femenino', '1199003388', 'mirta.b@mail.com', 'San Martin 2800, Munro'),
('28901234', 'Dario', 'Vera', '1985-03-12', 'Masculino', '1100114499', 'dario.v@mail.com', 'Velez Sarsfield 2900, Munro'),
('29012345', 'Isabel', 'Domínguez', '1987-01-20', 'Femenino', '1111225500', 'isabel.d@mail.com', 'Mitre 3000, Munro');

-- OBRA_SOCIAL
INSERT INTO OBRA_SOCIAL (nombre, plan) VALUES 
('OSDE', '210'),
('Swiss Medical', 'Nubial'),
('Galeno', 'Oro'),
('PAMI', 'General'),
('Medicus', 'Celeste');

/*
-- SEDE
INSERT INTO SEDE (nombre, direccion, localidad, provincia, telefono) VALUES ('Instituto de Resonancia', 'Yrigoyen 4020', 'Lanus', 'Buenos Aires', '1122334466');
*/

-- PROFESIONAL
INSERT INTO PROFESIONAL (nombre, apellido, matricula, especialidad, estado) VALUES
('Carlos', 'Mendizábal', 'MN-12345', 'Radiología e Imágenes', 'Activo'),
('Elena', 'Gutiérrez', 'MN-67890', 'Neurología', 'Activo'),
('Julián', 'Rossi', 'MN-45612', 'Cardiología', 'Activo');

-- CATEGORIA_CANCELACION
INSERT INTO CATEGORIA_CANCELACION (nombre_categoria) VALUES ('Bioseguridad');
INSERT INTO CATEGORIA_CANCELACION (nombre_categoria) VALUES ('Paciente');
INSERT INTO CATEGORIA_CANCELACION (nombre_categoria) VALUES ('Administrativo');

/*
-- TIPO_ESTUDIO (AGREGAR LOS TIPOS DE ESTUDIOS NECESARIOS, RECORDAR QUE SE VINCULA AL PACIENTE Y TURNO, SI UN TURNO ES CANCELADO POR EJEMPLO POR NO TENER AYUNO, AGREGAR VALOR EN LA TABLA CATEGORIA Y SUBCATEGORIA CANCELACION)
INSERT INTO TIPO_ESTUDIO (nombre_estudio, modalidad, duracion_estimada_min, requiere_contraste, requiere_ayuno) VALUES ();
*/

-- TIPO_PROTESIS
INSERT INTO TIPO_PROTESIS (descripcion, material, compatible_rm) VALUES 
('Stent Coronario', 'Acero Inoxidable', 0),
('Prótesis de Cadera', 'Titanio', 1),
('Clips de Aneurisma', 'Ferromagnético', 0),
('Válvula Cardíaca', 'Bioprótesis', 1),
('Placa y Tornillos', 'Titanio', 1),
('Implante Coclear', 'Electrónico', 0),
('Neuroestimulador', 'Electrónico', 0),
('Desfibrilador Automático (DAI)', 'Electrónico', 0),
('Válvula Derivación Peritoneal', 'Plástico/Metal', 1),
('Bomba de Insulina', 'Electrónico', 0),
('Expansor Mamario', 'Metálico/Silicona', 0),
('Prótesis de Rodilla', 'Cromo-Cobalto', 1),
('Suturas Metálicas', 'Acero', 1),
('Filtro de Vena Cava', 'Nitinol', 1),
('Shunt Ventrículo-Peritoneal', 'Silicona', 1);

-- MEDIO_PAGO
INSERT INTO MEDIO_PAGO (descripcion) VALUES ('Efectivo'), ('Tarjeta Débito'), ('Tarjeta Crédito'), ('Billetera Virtual: Mercado Pago'), ('Billetera Virtual: MODO');

/*
-- ESTADO_TURNO
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('asignado');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('cancelado');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('pendiente');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('reprogramado');
*/
-- SEGUNDO NIVEL

-- SUBCATEGORIA_CANCELACION
INSERT INTO SUBCATEGORIA_CANCELACION (id_categoria_cancelacion, nombre_subcategoria) VALUES 
(1, 'Dispositivo electrónico no compatible'),
(1, 'Material ferromagnético detectado'),
(2, 'Claustrofobia severa'),
(1, 'Embarazo primer trimestre'),
(2, 'Ausencia sin aviso'),
(3, 'Falta de orden médica'),
(2, 'Paciente no cumple ayuno'),
(1, 'Inestabilidad hemodinámica');

-- PACIENTE_COBERTURA (igual al total de pacientes registrados, id_obra social es 1 al 5)
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, fecha_desde, fecha_hasta, estado) VALUES
(1, 1, '2023-01-01', NULL, 'Activo'),
(2, 2, '2023-02-15', NULL, 'Activo'),
(3, 3, '2022-11-20', NULL, 'Activo'),
(4, 4, '2023-05-10', NULL, 'Activo'),
(5, 5, '2023-03-01', NULL, 'Activo'),
(6, 1, '2023-01-10', NULL, 'Activo'),
(7, 2, '2022-09-05', '2026-12-31', 'Activo'),
(8, 3, '2023-06-20', NULL, 'Activo'),
(9, 4, '2021-12-01', NULL, 'Activo'),
(10, 5, '2023-04-12', NULL, 'Activo'),
(11, 1, '2023-02-01', NULL, 'Activo'),
(12, 2, '2023-01-15', NULL, 'Activo'),
(13, 3, '2022-10-10', NULL, 'Activo'),
(14, 4, '2023-07-01', NULL, 'Activo'),
(15, 5, '2023-03-15', NULL, 'Activo'),
(16, 1, '2023-05-20', NULL, 'Activo'),
(17, 2, '2022-08-11', NULL, 'Activo'),
(18, 3, '2023-01-01', NULL, 'Activo'),
(19, 4, '2023-04-05', NULL, 'Activo'),
(20, 5, '2023-02-28', NULL, 'Activo'),
(21, 1, '2023-01-20', NULL, 'Activo'),
(22, 2, '2023-06-01', NULL, 'Activo'),
(23, 3, '2022-12-15', NULL, 'Activo'),
(24, 4, '2023-03-10', NULL, 'Activo'),
(25, 5, '2023-01-05', NULL, 'Activo'),
(26, 1, '2023-04-20', NULL, 'Activo'),
(27, 2, '2022-07-30', NULL, 'Activo'),
(28, 3, '2023-02-14', NULL, 'Activo'),
(29, 4, '2023-05-05', NULL, 'Activo'),
(30, 5, '2023-01-12', NULL, 'Activo'),
(31, 1, '2023-03-22', NULL, 'Activo'),
(32, 2, '2022-11-11', NULL, 'Activo'),
(33, 3, '2023-06-01', NULL, 'Activo'),
(34, 4, '2023-02-20', NULL, 'Activo'),
(35, 5, '2023-04-15', NULL, 'Activo'),
(36, 1, '2023-01-01', NULL, 'Activo'),
(37, 2, '2023-05-18', NULL, 'Activo'),
(38, 3, '2022-09-01', NULL, 'Activo'),
(39, 4, '2023-07-10', NULL, 'Activo'),
(40, 5, '2023-03-30', NULL, 'Activo'),
(41, 1, '2023-02-10', NULL, 'Activo'),
(42, 2, '2023-01-05', NULL, 'Activo'),
(43, 3, '2022-10-25', NULL, 'Activo'),
(44, 4, '2023-06-15', NULL, 'Activo'),
(45, 5, '2023-04-01', NULL, 'Activo'),
(46, 1, '2023-03-05', NULL, 'Activo'),
(47, 2, '2022-12-20', NULL, 'Activo'),
(48, 3, '2023-05-25', NULL, 'Activo'),
(49, 4, '2023-01-15', NULL, 'Activo'),
(50, 5, '2023-02-10', NULL, 'Activo');

/*
-- PROFESIONAL_SEDE
INSERT INTO PROFESIONAL_SEDE (id_profesional, id_sede) VALUES (1, 1);
INSERT INTO PROFESIONAL_SEDE (id_profesional, id_sede) VALUES (2, 1);

-- EQUIPO
INSERT INTO EQUIPO (id_sede, nombre_equipo) VALUES (1, 'Resonador X200PRO MAX');

-- SUBCATEGORIA_CANCELACION 
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Protesis Metalica',1);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Marcapasos',1);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Claustrofobia',2);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Ausencia',2);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Falta de triaje',3);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Ausencia Profesional',3);
*/

-- MOTIVO_CANCELACION 
INSERT INTO MOTIVO_CANCELACION (id_subcategoria_cancelacion, descripcion) VALUES 
-- Vinculados a Subcategoría 1 (Dispositivo electrónico no compatible)
(1, 'El paciente posee un marcapasos de modelo antiguo no compatible con RM'),
(1, 'Presencia de neuroestimulador gástrico sin certificado de compatibilidad'),
-- Vinculados a Subcategoría 2 (Material ferromagnético detectado)
(2, 'Esquirla metálica detectada en triaje previo por accidente laboral'),
(2, 'Prótesis dental fija con componentes de hierro que generan artefactos'),
-- Vinculados a Subcategoría 3 (Claustrofobia severa)
(3, 'El paciente sufrió un ataque de pánico al intentar ingresar al resonador'),
(3, 'Paciente manifiesta incapacidad de permanecer en espacios cerrados'),
-- Vinculados a Subcategoría 4 (Embarazo primer trimestre)
(4, 'Paciente confirma embarazo de 8 semanas; se posterga por seguridad'),
-- Vinculados a Subcategoría 5 (Ausencia sin aviso)
(5, 'Paciente no se presentó a la cita y no respondió llamados'),
-- Vinculados a Subcategoría 6 (Falta de orden médica)
(6, 'El paciente se presentó sin la orden física o digital requerida'),
(6, 'La orden médica no especifica la región anatómica a estudiar'),
-- Vinculados a Subcategoría 7 (Paciente no cumple ayuno)
(7, 'El paciente ingirió sólidos 2 horas antes del estudio con contraste'),
-- Vinculados a Subcategoría 8 (Inestabilidad hemodinámica)
(8, 'Paciente con picos de hipertensión durante la admisión en sede');

-- PACIENTE_PROTESIS (20)
INSERT INTO PACIENTE_PROTESIS (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante, fabricante, modelo, observaciones) VALUES 
(1, 1, 'Arteria Coronaria Derecha', '2015-05-20', 'Medtronic', 'Resolute Onyx', 'Paciente refiere control anual sin novedades.'),
(3, 2, 'Cadera Izquierda', '2018-11-12', 'Zimmer', 'Continuum', 'Prótesis de titanio, compatible con RM según carnet.'),
(5, 3, 'Cerebral (Aneurisma)', '2010-02-15', 'Codman', 'Classic Ferromagnetic', '¡ALERTA! Material ferromagnético, no apto para resonador.'),
(8, 4, 'Válvula Mitral', '2020-07-22', 'St. Jude', 'Masters Series', 'Bioprótesis validada por cardiología.'),
(10, 5, 'Fémur Derecho', '2019-03-10', 'Synthes', 'Expert Lateral Femoral', 'Placa y tornillos de titanio.'),
(12, 6, 'Oído Interno Derecho', '2021-01-15', 'Cochlear Ltd', 'Nucleus 7', 'Implante electrónico activo. Riesgo de inducción magnética.'),
(15, 7, 'Columna Lumbar (L4-L5)', '2016-09-30', 'Medtronic', 'RestoreSensor', 'Neuroestimulador para manejo de dolor crónico.'),
(18, 8, 'Pectoral Izquierdo (Subcutáneo)', '2017-04-18', 'Boston Scientific', 'Dynagen EL', 'DAI activo. Requiere programación modo RM por técnico.'),
(22, 9, 'Abdominal', '2022-10-05', 'Codman', 'Hakim Programmable', 'Válvula de derivación con ajuste magnético externo.'),
(25, 10, 'Región Abdominal Izquierda', '2021-08-11', 'Roche', 'Accu-Chek Solo', 'Bomba externa, debe retirarse antes de ingresar a la sala.'),
(28, 2, 'Cadera Derecha', '2020-01-20', 'Zimmer', 'Trilogy', 'Segunda intervención en el paciente.'),
(30, 11, 'Mama Derecha', '2021-12-05', 'Mentor', 'CPX4 with Magnetic Port', 'Contiene puerto magnético interno, incompatible con RM.'),
(33, 12, 'Rodilla Izquierda', '2019-05-25', 'Smith & Nephew', 'Journey II', 'Prótesis total de rodilla.'),
(35, 13, 'Esternón', '2015-03-12', 'Ethicon', 'Stainless Steel Suture', 'Suturas de acero tras cirugía cardíaca.'),
(38, 14, 'Vena Cava Inferior', '2018-10-15', 'Cook Medical', 'Celect Platinum', 'Filtro de nitinol permanente.'),
(40, 15, 'Sistema Ventricular', '2020-08-30', 'Medtronic', 'Strata II', 'Shunt ajustable.'),
(42, 5, 'Radio Brazo Izquierdo', '2022-06-14', 'Synthes', 'LCP Plate', 'Paciente accidentado recientemente.'),
(45, 1, 'Arteria Descendente Anterior', '2014-04-01', 'Boston Scientific', 'Synergy', 'Stent liberador de fármacos.'),
(48, 2, 'Cadera Izquierda', '2017-02-18', 'DePuy Synthes', 'Pinnacle', 'Material compatible.'),
(50, 6, 'Oído Interno Izquierdo', '2022-01-10', 'Advanced Bionics', 'HiRes Ultra 3D', 'Implante coclear de última generación.');


-- TABLAS PRINCIPALES, IMPORTANTES!!!!!!!

-- TURNO (40)
INSERT INTO TURNO (id_paciente, id_profesional, id_motivo_cancelacion, fecha_turno, estado_turno, fecha_solicitud, canal_solicitud, observaciones) VALUES 
-- TURNOS REALIZADOS (Pacientes sin problemas o con prótesis compatibles)
(1, 1, NULL, '2024-01-10', 'REALIZADO', '2024-01-02', 'WhatsApp', 'Paciente con stent, trajo credencial de compatibilidad.'),
(2, 2, NULL, '2024-01-10', 'REALIZADO', '2024-01-03', 'Web', 'Estudio cerebral de control.'),
(4, 1, NULL, '2024-01-11', 'REALIZADO', '2024-01-05', 'Presencial', 'Sin observaciones.'),
(6, 3, NULL, '2024-01-11', 'REALIZADO', '2024-01-05', 'Teléfono', 'Paciente colaborador.'),
(7, 2, NULL, '2024-01-12', 'REALIZADO', '2024-01-06', 'WhatsApp', 'Ingresó por guardia.'),
(9, 1, NULL, '2024-01-12', 'REALIZADO', '2024-01-07', 'Web', 'Sin contraindicaciones.'),
(11, 2, NULL, '2024-01-13', 'REALIZADO', '2024-01-08', 'WhatsApp', 'Control post-quirúrgico.'),
(13, 3, NULL, '2024-01-13', 'REALIZADO', '2024-01-09', 'Teléfono', 'Paciente con buena tolerancia.'),

-- TURNOS CANCELADOS POR BIOSEGURIDAD (Crucial para tu análisis de prevención)
(5, 1, 1, '2024-01-14', 'CANCELADO', '2024-01-10', 'WhatsApp', 'Se detectó marcapasos no compatible en admisión.'),
(12, 2, 2, '2024-01-14', 'CANCELADO', '2024-01-10', 'Web', 'Implante coclear detectado, alto riesgo de daño.'),
(30, 1, 1, '2024-01-15', 'CANCELADO', '2024-01-11', 'WhatsApp', 'Expansor mamario con puerto magnético.'),
(3, 2, 4, '2024-01-15', 'CANCELADO', '2024-01-11', 'Presencial', 'Paciente con cadera de titanio, pero manifiesta claustrofobia extrema.'),

-- TURNOS CANCELADOS POR MOTIVOS ADMINISTRATIVOS O PACIENTE
(14, 3, 9, '2024-01-16', 'CANCELADO', '2024-01-12', 'Teléfono', 'No trajo la orden médica física.'),
(16, 1, 11, '2024-01-16', 'CANCELADO', '2024-01-12', 'Web', 'Paciente desayunó antes del estudio con contraste.'),
(20, 2, 8, '2024-01-17', 'CANCELADO', '2024-01-13', 'WhatsApp', 'Paciente no se presentó a la cita.'),
(25, 3, 10, '2024-01-17', 'CANCELADO', '2024-01-13', 'Presencial', 'Orden médica mal confeccionada, ilegible.'),

-- MÁS TURNOS REALIZADOS
(10, 1, NULL, '2024-01-18', 'REALIZADO', '2024-01-14', 'Web', 'Prótesis de fémur compatible.'),
(15, 2, NULL, '2024-01-18', 'REALIZADO', '2024-01-14', 'WhatsApp', 'Neuroestimulador en modo RM activado.'),
(17, 3, NULL, '2024-01-19', 'REALIZADO', '2024-01-15', 'Teléfono', 'Sin hallazgos en triaje.'),
(19, 1, NULL, '2024-01-19', 'REALIZADO', '2024-01-15', 'Web', 'Estudio realizado con éxito.'),
(21, 2, NULL, '2024-01-20', 'REALIZADO', '2024-01-16', 'WhatsApp', 'Todo en orden.'),
(23, 3, NULL, '2024-01-20', 'REALIZADO', '2024-01-16', 'Presencial', 'Control de columna.'),
(27, 1, NULL, '2024-01-21', 'REALIZADO', '2024-01-17', 'Web', 'Sin problemas.'),
(29, 2, NULL, '2024-01-21', 'REALIZADO', '2024-01-17', 'Teléfono', 'Paciente de PAMI.'),

-- CASOS DE CANCELACIÓN ADICIONALES
(33, 3, 5, '2024-01-22', 'CANCELADO', '2024-01-18', 'WhatsApp', 'Ataque de pánico antes de entrar al tubo.'),
(40, 1, 12, '2024-01-22', 'CANCELADO', '2024-01-18', 'Web', 'Presión arterial muy alta en el momento del turno.'),
(45, 2, 8, '2024-01-23', 'CANCELADO', '2024-01-19', 'Teléfono', 'Ausente sin aviso.'),
(48, 3, 9, '2024-01-23', 'CANCELADO', '2024-01-19', 'Presencial', 'Olvidó la orden médica en su domicilio.'),

-- BLOQUE FINAL DE REALIZADOS
(35, 1, NULL, '2024-01-24', 'REALIZADO', '2024-01-20', 'Web', 'Suturas metálicas compatibles.'),
(38, 2, NULL, '2024-01-24', 'REALIZADO', '2024-01-20', 'WhatsApp', 'Filtro de vena cava compatible.'),
(42, 3, NULL, '2024-01-25', 'REALIZADO', '2024-01-21', 'Teléfono', 'Placa de radio compatible.'),
(50, 1, NULL, '2024-01-25', 'REALIZADO', '2024-01-21', 'Web', 'Implante coclear 3D compatible (según protocolo).'),
(22, 2, NULL, '2024-01-26', 'REALIZADO', '2024-01-22', 'WhatsApp', 'Válvula Hakim ajustada tras RM.'),
(24, 3, NULL, '2024-01-26', 'REALIZADO', '2024-01-22', 'Presencial', 'Sin novedades.'),
(26, 1, NULL, '2024-01-27', 'REALIZADO', '2024-01-23', 'Web', 'Control abdominal.'),
(28, 2, NULL, '2024-01-27', 'REALIZADO', '2024-01-23', 'Teléfono', 'Cadera de Zimmer compatible.'),
(32, 3, NULL, '2024-01-28', 'REALIZADO', '2024-01-24', 'WhatsApp', 'Control de columna cervical.'),
(34, 1, NULL, '2024-01-28', 'REALIZADO', '2024-01-24', 'Web', 'Sin observaciones.'),
(36, 2, NULL, '2024-01-29', 'REALIZADO', '2024-01-25', 'Teléfono', 'Paciente mayor, requiere asistencia.'),
(44, 3, NULL, '2024-01-29', 'REALIZADO', '2024-01-25', 'Presencial', 'Estudio de rodilla.');

/*
-- EVIDENCIA_ADJUNTA (al menos una evidencia adjunta por paciente protesis)
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (1);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (2);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (3);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (4);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (5);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (6);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (7);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (8);
*/


-- TRIAJE_BIOSEGURIDAD (15)
INSERT INTO TRIAJE_BIOSEGURIDAD (id_turno, fecha_triaje, marcapasos, protesis_metalica, clips_aneurisma, implante_coclear, claustrofobia, apto_resonancia, observaciones) VALUES 
-- Triajes de turnos realizados con éxito
(1, '2024-01-10', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Stent coronario compatible. Trae carnet.'),
(2, '2024-01-10', FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, 'Paciente sin objetos metálicos.'),
(4, '2024-01-11', FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, 'Control estándar realizado.'),
(6, '2024-01-11', FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, 'Sin observaciones.'),
(10, '2024-01-18', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Prótesis de fémur (Titanio) compatible.'),
(15, '2024-01-18', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Neuroestimulador configurado en modo RM.'),
(22, '2024-01-26', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Válvula Hakim sin contraindicaciones.'),

-- Triajes que resultaron en CANCELACIÓN (ID_TURNO dentro del rango 1-40)
(5, '2024-01-14', TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, 'Se confirma marcapasos antiguo. No se puede ingresar.'),
(12, '2024-01-14', FALSE, FALSE, FALSE, TRUE, FALSE, FALSE, 'Implante coclear no compatible detectado en entrevista.'),
(30, '2024-01-15', FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, 'Expansor mamario con imán interno detectado.'),
(33, '2024-01-22', FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, 'Paciente no tolera el ingreso al equipo por claustrofobia.'),

-- Más casos exitosos (Corregido el ID 50 por el 32 que sí existe)
(35, '2024-01-24', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Suturas esternales de acero compatibles.'),
(38, '2024-01-24', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Filtro de vena cava verificado.'),
(40, '2024-01-22', FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'Placa en brazo izquierdo verificada.'),
(32, '2024-01-28', FALSE, FALSE, FALSE, TRUE, FALSE, TRUE, 'Implante coclear moderno compatible con protocolo 3T.');

-- ESTUDIO (8)
INSERT INTO ESTUDIO (id_turno, concepto_general, tipo_estudio, requiere_triaje, usa_contraste, costo_total_estudio, fecha_estudio, estado_estudio, observaciones) VALUES 
(1, 'Resonancia de Tórax', 'Cardiológica', TRUE, FALSE, 45000.00, '2024-01-10', 'COMPLETADO', NULL),
(2, 'Resonancia de Cerebro', 'Neurológica', TRUE, TRUE, 55000.00, '2024-01-10', 'COMPLETADO', NULL),
(4, 'Resonancia de Rodilla', 'Traumatológica', TRUE, FALSE, 38000.00, '2024-01-11', 'COMPLETADO', NULL),
(6, 'Resonancia de Columna', 'Traumatológica', TRUE, FALSE, 42000.00, '2024-01-11', 'COMPLETADO', NULL),
(7, 'Resonancia de Abdomen', 'Gastroenterológica', TRUE, TRUE, 60000.00, '2024-01-12', 'COMPLETADO', NULL),
(10, 'Resonancia de Fémur', 'Traumatológica', TRUE, FALSE, 38000.00, '2024-01-18', 'COMPLETADO', NULL),
(15, 'Resonancia de Columna Lumbar', 'Neurológica', TRUE, FALSE, 42000.00, '2024-01-18', 'COMPLETADO', NULL),
(32, 'Resonancia de Oído', 'Otorrinolaringológica', TRUE, TRUE, 52000.00, '2024-01-25', 'COMPLETADO', NULL);

-- RESULTADO (CONSIDERAR QUE EL RESULTADO TIENE QUE SER DUESPUES DE LA FECHA DE TURNO!)
INSERT INTO RESULTADO (id_estudio, fecha_resultado, conclusion, informe, url_informe) VALUES 
(9, '2024-01-12', NULL, NULL, 'https://clinica.com/informes/res_001.pdf'),
(10, '2024-01-12', NULL, NULL, 'https://clinica.com/informes/res_002.pdf'),
(11, '2024-01-13', NULL, NULL, 'https://clinica.com/informes/res_003.pdf'),
(12, '2024-01-13', NULL, NULL, 'https://clinica.com/informes/res_004.pdf'),
(13, '2024-01-14', NULL, NULL, 'https://clinica.com/informes/res_005.pdf');

/*
-- COSTO_ESTUDIO  
INSERT INTO COSTO_ESTUDIO (id_estudio, costo_insumo, costo_profesional, costo_total) VALUES (1);
*/

-- FACTURACION
INSERT INTO FACTURACION (id_paciente, id_estudio, id_medio_pago, fecha_facturacion, monto_cobertura, monto_total, estado_pago, numero_comprobante) VALUES 
(1, 9, 1, '2024-01-10', 36000.00, 45000.00, 'PAGADO', 'FAC-0001'),
(2, 10, 2, '2024-01-10', 44000.00, 55000.00, 'PAGADO', 'FAC-0002'),
(4, 11, 3, '2024-01-11', 30400.00, 38000.00, 'PENDIENTE', 'FAC-0003'),
(6, 12, 1, '2024-01-11', 42000.00, 42000.00, 'PAGADO', 'FAC-0004'),
(7, 13, 2, '2024-01-12', 48000.00, 60000.00, 'PAGADO', 'FAC-0005');

-- DETALLE_FACTURACION 
INSERT INTO DETALLE_FACTURACION (id_facturacion, concepto, cantidad, precio_unitario, descuento, importe, fecha_desde, fecha_hasta) VALUES 
(1, 'Servicio de Resonancia Magnética', 1, 45000.00, 0.00, 45000.00, '2024-01-10', '2024-01-10'),
(2, 'Servicio de Resonancia con Contraste', 1, 55000.00, 0.00, 55000.00, '2024-01-10', '2024-01-10'),
(3, 'Servicio de Resonancia Traumatológica', 1, 38000.00, 0.00, 38000.00, '2024-01-11', '2024-01-11'),
(4, 'Servicio de Resonancia de Columna', 1, 42000.00, 0.00, 42000.00, '2024-01-11', '2024-01-11'),
(5, 'Servicio de Resonancia Abdominal Completa', 1, 60000.00, 0.00, 60000.00, '2024-01-12', '2024-01-12');
