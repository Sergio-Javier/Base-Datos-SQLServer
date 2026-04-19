#!/bin/bash

# Colores para que sea más fácil leer la terminal
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Esperando a que el servicio db-server se estabilice...${NC}"

# Función para verificar el estado de un contenedor
check_mysql() {
    local container_name=$1
    echo -n "Verificando $container_name... "
    
    # El comando 'mysqladmin ping' verifica si el motor acepta conexiones
    # Usamos la variable de entorno MYSQL_ROOT_PASSWORD que viene del .env/Makefile
    until docker exec "$container_name" mysqladmin ping -u root -p"${MYSQL_ROOT_PASSWORD}" --silent; do
        echo -n "."
        sleep 2
    done
    
    echo -e " ${GREEN}¡LISTO!${NC}"
}

# Ejecutamos la validación solo para el contenedor unificado
check_mysql "db-server"

echo -e "${GREEN}El servidor de base de datos está operativo. Procediendo con la inyección.${NC}"