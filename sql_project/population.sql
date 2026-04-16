-- usar base de datos creada en el proyecto
USE clinica_resonancias;

-- PRIMER NIVEL

-- PACIENTE
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();
INSERT INTO PACIENTE (dni, nombre, apellido, fecha_nacimiento, sexo, telefono, email, domicilio) VALUES ();

-- OBRA_SOCIAL
INSERT INTO OBRA_SOCIAL (nombre, plan) VALUES ('OSDE', '310');
INSERT INTO OBRA_SOCIAL (nombre, plan) VALUES ('MEDICUS', 'CELESTE');

-- SEDE
INSERT INTO SEDE (nombre, direccion, localidad, provincia, telefono) VALUES ('Instituto de Resonancia', 'Yrigoyen 4020', 'Lanus', 'Buenos Aires', '1122334466');

-- PROFESIONAL
INSERT INTO PROFESIONAL (nombre, apellido, matricula, especialidad, estado) VALUES ();
INSERT INTO PROFESIONAL (nombre, apellido, matricula, especialidad, estado) VALUES ();

-- TIPO_ESTUDIO (AGREGAR LOS TIPOS DE ESTUDIOS NECESARIOS, RECORDAR QUE SE VINCULA AL PACIENTE Y TURNO, SI UN TURNO ES CANCELADO POR EJEMPLO POR NO TENER AYUNO, AGREGAR VALOR EN LA TABLA CATEGORIA Y SUBCATEGORIA CANCELACION)
INSERT INTO TIPO_ESTUDIO (nombre_estudio, modalidad, duracion_estimada_min, requiere_contraste, requiere_ayuno) VALUES ();

-- TIPO_PROTESIS
INSERT INTO TIPO_PROTESIS (descripcion, material, modelo, compatible_rm) VALUES ();
INSERT INTO TIPO_PROTESIS (descripcion, material, modelo, compatible_rm) VALUES ();
INSERT INTO TIPO_PROTESIS (descripcion, material, modelo, compatible_rm) VALUES ();
INSERT INTO TIPO_PROTESIS (descripcion, material, modelo, compatible_rm) VALUES ();

-- CATEGORIA_CANCELACION
INSERT INTO CATEGORIA_CANCELACION (categoria_motivo) VALUES ('Bioseguridad');
INSERT INTO CATEGORIA_CANCELACION (categoria_motivo) VALUES ('Paciente');
INSERT INTO CATEGORIA_CANCELACION (categoria_motivo) VALUES ('Administrativo');

-- ESTADO_TURNO
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('asignado');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('cancelado');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('pendiente');
INSERT INTO ESTADO_TURNO (descripcion) VALUES ('reprogramado');

-- SEGUNDO NIVEL

-- PACIENTE_COBERTURA (igual al total de pacientes registrados, id_obra social es 1 o 2)
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');
INSERT INTO PACIENTE_COBERTURA (id_paciente, id_obra_social, numero_afiliado, estado) VALUES ('');

-- PROFESIONAL_SEDE
INSERT INTO PROFESIONAL_SEDE (id_profesional, id_sede) VALUES (1, 1);
INSERT INTO PROFESIONAL_SEDE (id_profesional, id_sede) VALUES (2, 1);

-- EQUIPO
INSERT INTO EQUIPO (id_sede, nombre_equipo) VALUES (1, 'Resonador X200PRO MAX');

-- PACIENTE_PROTESIS (8)
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();
INSERT INTO EQUIPO (id_paciente, id_tipo_protesis, ubicacion_anatomica, fecha_implante ) VALUES ();


-- SUBCATEGORIA_CANCELACION 
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Protesis Metalica',1);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Marcapasos',1);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Claustrofobia',2);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Ausencia',2);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Falta de triaje',3);
INSERT INTO SUBCATEGORIA_CANCELACION (subcategoria_motivo, id_categoria_cancelacion) VALUES ('Ausencia Profesional',3);

-- TERCER NIVEL

-- MOTIVO_CANCELACION 
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('1',1,'El paciente no puede ingresar al rm por protesis');
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('1',2,'El paciente no puede ingresar al rm por marcapasos');
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('2',1,'El paciente no puede ingresar al rm por problemas psicologicos');
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('2',2,'El paciente no se presento al turno');
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('3',1,'El paciente no presenta documentacion requerida');
INSERT INTO MOTIVO_CANCELACION (id_categoria_cancelacion, id_subcategoria_cancelacion,descripcion) VALUES ('3',2,'El paciente no puede ser atendido por ausencia de personal');

-- TURNO (8 son paceinte con protesis o marcapasos)
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 1, 1, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 2, 1, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 3, 1, 1, 2, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 4, 1, 1, 2, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 5, 1, 1, 3, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 6, 1, 1, 4, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 7, 1, 1, 5, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 8, 1, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 9, 1, 1, 'fecah y hora', 1);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 10, 1, 1,'fecah y hora', 1);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 11, 2, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 12, 2, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 13, 2, 1, 1, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 14, 2, 1, 2, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 15, 2, 1, 5, 'fecah y hora', 2);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 16, 2, 1, 6, 'fecah y hora', 4);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 17, 2, 1, 6, 'fecah y hora', 4);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 18, 2, 1, 'fecah y hora', 1);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 19, 2, 1, 'fecah y hora', 1);
INSERT INTO TURNO (id_paciente, id_tipo_estudio, id_sede, id_profesional, id_equipo, id_motivo_cancelacion, fecha_hora_turno, id_estado_turno, fecha_solicitud) VALUES (1, , 20, 2, 1, 'fecah y hora', 1);

-- EVIDENCIA_ADJUNTA (al menos una evidencia adjunta por paciente protesis)
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (1);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (2);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (3);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (4);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (5);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (6);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (7);
INSERT INTO EVIDENCIA_ADJUNTA (id_paciente_protesis, tipo_documento, nombre_archivo, url_archivo, fecha_carga) VALUES (8);

-- CUARTO NIVEL

-- TRIAJE_BIOSEGURIDAD (DEBE COINCIDIR CON LA CANTIDAD DE TURNOS Y EL PACIENTE QUE TIENE ESE TURNO, SON 20)
INSERT INTO EVIDENCIA_ADJUNTA (id_turno, fecha_triaje, marcapasos, protesis_metalica, clips_aneurisma, implante_coclear, claustrofobia, apto_resonancia,observaciones) VALUES (1);

-- ESTUDIO (LA FECHA DEBE COINCIDIR CON LA FECHA DEL DIA DEL TURNO, CONTRASTE COMPLETAR COMO SI O NO, SON 20)
INSERT INTO ESTUDIO (id_turno, fecha_estudio, estado_estudio, requiere_contraste, observaciones) VALUES (1);

-- RESULTADO (CONSIDERAR QUE EL RESULTADO TIENE QUE SER DUESPUES DE LA FECHA DE TURNO!)
INSERT INTO RESULTADO (id_estudio, fecha_resultado, conclusion, informe, url_informe ) VALUES (1);

-- COSTO_ESTUDIO  
INSERT INTO COSTO_ESTUDIO (id_estudio, costo_insumo, costo_profesional, costo_total) VALUES (1);

-- FACTURACION (LA MISMA CANTIDAD DE PACIENTES, SI UN PACIENTE SE HACE MAS DE UN ESTUDIO, CONTEMPLAR LA MISMA CANTIDAD DE ESTUDIOS QUE SE HAYAN COMPLETADO!, LA FECHA DE FACTURACION ES LA MISMA QUE LA DEL DIA QUE SE CONCRETA EL ESTUDIO)
INSERT INTO FACTURACION (numero_factura, id_paciente, id_estudio, fecha_facturacion) VALUES (1);

-- DETALLE_FACTURACION 
INSERT INTO DETALLE_FACTURACION (id_facturacion, concepto, cantidad, precio_unitario, importe) VALUES (1);
