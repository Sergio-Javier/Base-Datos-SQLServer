#!make
include .env
export $(shell sed 's/=.*//' .env)

# --- Variables de Conexión ---
# Usamos los nombres de los servicios definidos en el docker-compose
CONTAINER_OLTP=db_oltp
CONTAINER_DW=db_dw

# Usamos las variables nuevas del .env
DB_OLTP=$(MYSQL_DATABASE_OLTP)
DB_DW=$(MYSQL_DATABASE_DW)
PASSWORD=$(MYSQL_ROOT_PASSWORD)

# --- Rutas de Archivos ---
# Transaccional (OLTP)
STRUCT_OLTP=./sql_project/database_structure.sql
POP_OLTP=./sql_project/population.sql
OBJ_DIR_OLTP=./sql_project/database_objects/

# Data Warehouse (DW)
STRUCT_DW=./sql_dw/dw_structure.sql
POP_DW=./sql_dw/load_initial_data.sql

# Objetos para la transaccional
FILES_OLTP=vistas funciones stored_procedures triggers roles_user

.PHONY: all up objects-oltp access-oltp access-dw down backup-oltp

# Levanta todo y popula ambas bases
all: up objects-oltp

up:
	@echo "Levantando contenedores (OLTP y DW)..."
	docker compose up -d --build
	@echo "Esperando a que MySQL esté listo..."
	bash mysql_wait.sh
	
	@echo "--- Inyectando Transaccional ($(DB_OLTP)) ---"
	docker exec -i $(CONTAINER_OLTP) mysql -u root -p"$(PASSWORD)" $(DB_OLTP) < $(STRUCT_OLTP)
	docker exec -i $(CONTAINER_OLTP) mysql -u root -p"$(PASSWORD)" --local-infile=1 $(DB_OLTP) < $(POP_OLTP)
	
	@echo "--- Inyectando Data Warehouse ($(DB_DW)) ---"
	docker exec -i $(CONTAINER_DW) mysql -u root -p"$(PASSWORD)" $(DB_DW) < $(STRUCT_DW)
	# Solo si tienes datos estáticos iniciales en el DW
	if [ -f $(POP_DW) ]; then \
		docker exec -i $(CONTAINER_DW) mysql -u root -p"$(PASSWORD)" $(DB_DW) < $(POP_DW); \
	fi

objects-oltp:
	@echo "Creando objetos en la Transaccional..."
	@for file in $(FILES_OLTP); do \
		echo "Procesando $$file..."; \
		docker exec -i $(CONTAINER_OLTP) mysql -u root -p"$(PASSWORD)" $(DB_OLTP) < $(OBJ_DIR_OLTP)$$file.sql; \
	done

# Accesos rápidos
access-oltp:
	docker exec -it $(CONTAINER_OLTP) mysql -u root -p$(PASSWORD) $(DB_OLTP)

access-dw:
	docker exec -it $(CONTAINER_DW) mysql -u root -p$(PASSWORD) $(DB_DW)

# Backups independientes
backup-oltp:
	@mkdir -p ./backup
	docker exec $(CONTAINER_OLTP) mysqldump --routines=true -u root -p$(PASSWORD) $(DB_OLTP) > ./backup/oltp-$(DB_OLTP).sql

backup-dw:
	@mkdir -p ./backup
	docker exec $(CONTAINER_DW) mysqldump --routines=true -u root -p$(PASSWORD) $(DB_DW) > ./backup/dw-$(DB_DW).sql

down:
	@echo "Bajando servicios y limpiando..."
	docker compose down