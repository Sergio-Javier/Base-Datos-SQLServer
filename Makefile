#!make
include .env
export $(shell sed 's/=.*//' .env)

# --- Variables de Conexión ---
# Un solo contenedor para ambas bases de datos
CONTAINER_NAME=db-server
DB_OLTP=$(MYSQL_DATABASE_OLTP)
DB_DW=$(MYSQL_DATABASE_DW)
PASSWORD=$(MYSQL_ROOT_PASSWORD)

# --- Rutas de Archivos ---

STRUCT_OLTP=./sql_project/database_structure.sql
POP_OLTP=./sql_project/population.sql
OBJ_DIR_OLTP=./sql_project/database_objects/


STRUCT_DW=./sql_dw/dw_structure.sql
POP_DW_DIM=./sql_dw/LOAD_INITIAL_DATA/01_populate_dimensions.sql
POP_DW_FACTS=./sql_dw/LOAD_INITIAL_DATA/02_populate_facts.sql
FILES_OLTP=vistas funciones stored_procedures triggers roles_user

.PHONY: all up objects-oltp access-db down
all: up objects-oltp

up:
	@echo "Levantando contenedor único de base de datos..."
	docker compose up -d --build
	@echo "Esperando a que MySQL esté listo..."
	bash mysql_wait.sh
	
	@echo "--- Inyectando Estructuras ---"
	docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_OLTP) < $(STRUCT_OLTP)
	docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_DW) < $(STRUCT_DW)
	
	@echo "--- Inyectando Datos Transaccionales (OLTP) ---"
	docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_OLTP) < $(POP_OLTP)
	
	@echo "--- Ejecutando Proceso ETL (DWH) ---"
	@echo "Cargando Dimensiones..."
	docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_DW) < $(POP_DW_DIM)
	@echo "Cargando Fact Tables..."
	docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_DW) < $(POP_DW_FACTS)

objects-oltp:
	@echo "Creando objetos adicionales en la Transaccional..."
	@for file in $(FILES_OLTP); do \
		if [ -f $(OBJ_DIR_OLTP)$$file.sql ]; then \
			echo "Procesando $$file..."; \
			docker exec -i $(CONTAINER_NAME) mysql -u root -p"$(PASSWORD)" $(DB_OLTP) < $(OBJ_DIR_OLTP)$$file.sql; \
		fi \
	done

access-db:
	docker exec -it $(CONTAINER_NAME) mysql -u root -p$(PASSWORD)

down:
	@echo "Bajando servicios y limpiando volúmenes..."
	docker compose down -v