# 🏥 Sistema de Gestión: Clínica de Resonancias Magnéticas

## 📝 Problemática a resolver
Muchas veces la clínica se encuentra con pacientes que deben realizarse resonancias magnéticas, y los mismos pueden ser rechazados por diferentes motivos, provocando que tanto el paciente como la clínica pierdan tiempo, lo que también implica un gasto para el establecimiento.

## 🎯 Objetivo
Realizar una base de datos específica que cargue los datos de los pacientes que se atiendan en la clínica y sus sedes, recolectando información de los mismos para detectar a tiempo si el paciente es apto o no para realizarse el estudio, y que los profesionales puedan realizar realizar los estudios por otros medios.

Se iniciará con una base de datos transaccional con la cual recolectar información general del paciente para luego poder realizar una agrupación para un análisis más específico, donde se obtendrá información variada de la cantidad de pacientes atendidos en determinado tiempo, la división de los grupos demográficos, quienes fueron aptos o no, etc.

---

# DER - INICIAL

!["DER-OLTP"](https://github.com/Sergio-Javier/Proyecto_mineria_resonancia/blob/main/Captura%20de%20pantalla%202026-04-05%20152601.png?raw=true)
_________________________________________________________________________________________________________________________________

## 🏗️ Información importante sobre la estructura optada y algunas especificaciones
Desde una perspectiva de arquitectura de datos, este diseño es altamente funcional y robusto para resolver la problemática planteada. La estructura captura los puntos críticos de fricción donde se pierde eficiencia operativa. Para transformar esta base transaccional (OLTP) en un Data Warehouse (DWH) enfocado en reducir cancelaciones y evaluar la aptitud del paciente, estas son las razones por las cuales el modelo actual es útil:

### 1. Identificación de la "Aptitud" (Métrica Crítica)
La tabla **TRIAJE_BIOSEGURIDAD** es el núcleo de tu análisis. Al contener campos específicos sobre contraindicaciones como marcapasos, protesis_metalica e implante_coclear, permite cruzar estos datos con la columna `apto_resonancia`.
* **Utilidad para el DWH**: Podrás crear una dimensión de "Factores de Riesgo" para identificar qué condiciones específicas causan la mayoría de las cancelaciones.

### 2. Análisis de Cancelaciones y Eficiencia
La tabla **TURNO** permite rastrear el `estado_turno`. Al tener la `fecha_solicitud` y la `fecha_hora_turno`, el Data Warehouse podrá calcular el "tiempo perdido" o la capacidad ociosa del equipo médico.
* **Utilidad para el DWH**: Cruzando `estado_turno = 'CANCELADO'` con las observaciones de **TRIAJE_BIOSEGURIDAD**, se puede determinar cuántos turnos se perdieron por no realizar el triaje de forma temprana.

### 3. Prevención Proactiva (Análisis de Prótesis)
Las tablas **PACIENTE_PROTESIS** y **TIPO_PROTESIS** son fundamentales para un análisis preventivo. Al tener campos como `compatible_rm` y `material`, el sistema puede alertar antes de asignar el turno si el paciente tiene un objeto incompatible.
* **Utilidad para el DWH**: Permitirá medir la efectividad de la validación de evidencias (tabla **EVIDENCIA_ADJUNTA**) para evitar que el paciente llegue a la sede si su prótesis no es apta.

---

## 📊 Propuesta de Estructura para el Data Warehouse (Modelo en Estrella)
Para realizar el análisis que buscas, deberías orientar el Data Warehouse hacia un Modelo en Estrella. Esto simplifica las consultas y mejora el rendimiento analítico.

* **Tabla de Hechos (Fact Table):** `Hechos_Turnos`. Aquí guardarías las métricas: duración del turno, cantidad de turnos cancelados, monto perdido (si integras costos).
* **Dimensiones:**
    * `Dim_Paciente`: Edad, sexo, ubicación.
    * `Dim_Estudio`: Tipo de resonancia, si usa contraste.
    * `Dim_Triaje`: Resultados de bioseguridad.
    * `Dim_Tiempo`: Fecha, hora, día de la semana.
    * `Dim_Sede/Equipo`: Para ver si ciertas sedes o equipos tienen más cancelaciones que otras.

---

## 🚀 Inicio Rápido (Colaboradores)
Para trabajar en este proyecto utilizando **GitHub Codespaces**, sigue estos pasos:

### 1. Configuración del Entorno
Al abrir el Codespace, el sistema detectará el archivo `docker-compose.yml`. Sin embargo, antes de iniciar, debes configurar tus credenciales:
1.  Localiza el archivo `.env.example` en la raíz.
2.  Crea una copia y renómbrala a `.env`.
3.  Dentro del `.env`, define tus variables (puedes usar las de ejemplo o las tuyas propias):

```env
MYSQL_DATABASE=clinica_resonancias
MYSQL_ROOT_PASSWORD=root
MYSQL_USER=root
```

---

# Despliegue Automático
Hemos automatizado la creación de la base de datos, las tablas y los objetos (vistas, funciones, etc.) mediante un Makefile.

Ejecuta el siguiente comando en la terminal:
```bash
make all
```

¿Qué hace este comando?

* Up: Levanta el contenedor de MySQL en segundo plano.

* Wait: Ejecuta un script de cortesía para asegurar que el motor de la base de datos esté listo.

* Structure: Crea automáticamente la base de datos clinica_resonancias y todas sus tablas.

* Objects: Carga las vistas, funciones, procedimientos y triggers definidos en el proyecto.

# 🛠️ Comandos Útiles del Makefile

* make up: Solo levanta el contenedor e inyecta la estructura básica.

* make test-db: Ejecuta un script de verificación para ver las tablas creadas.

* make access-db: Te da acceso directo a la terminal de MySQL dentro del contenedor.

* make down: Detiene los servicios y limpia el contenedor.

---

# 📂 Estructura del Proyecto SQL

El progreso del equipo se organiza en la carpeta sql_project/:

database_structure.sql: Esquema principal de tablas (Pacientes, Turnos, Triaje).

database_objects/: Carpeta con scripts individuales para Vistas, Funciones y Stored Procedures.

check_db_objects.sql: Consultas de auditoría para verificar el estado de la DB.

---

# 🤝 Reglas de Sincronización

No subas el archivo .env: Ya está configurado en el .gitignore.

Actualizaciones: Si un compañero añade una nueva vista o tabla, haz git pull y luego ejecuta make all para actualizar tu base de datos local.

Docker: Recuerda que si cambias tu contraseña en el .env, deberás ejecutar docker compose down -v para que MySQL tome los nuevos cambios.

---

# ✅ ¿Cómo sé si todo funcionó?
Una vez ejecutado make all, puedes correr make test-db. Deberías ver un listado de tablas como PACIENTE, TURNO y TRIAJE_BIOSEGURIDAD indicando que el entorno está listo para el análisis de datos.

---

#👥 Cómo trabajarán ellos en conjunto

Para que todos vean el progreso y no haya choques, diles que sigan esta rutina:

* Antes de empezar el día: Ejecutar git pull para descargar lo que otros subieron.

* Sincronizar la DB: Después del pull, ejecutar make all. Esto actualizará su base de datos local en Docker con las nuevas tablas o cambios que hicieron sus compañeros.

* Subir avances: Cuando terminen un archivo en database_objects/, hacer git add, git commit y git push.
