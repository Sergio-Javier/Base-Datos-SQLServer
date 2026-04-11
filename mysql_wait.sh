#!/bin/bash

# Colores para que sea más fácil leer la terminal
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Esperando a que los servicios de MySQL se estabilicen...${NC}"

# Función para verificar el estado de un contenedor
check_mysql() {
    local container_name=$1
    echo -n "Verificando $container_name... "
    
    # El comando 'mysqladmin ping' es la forma oficial de saber si el motor está listo
    # Usamos la variable de entorno MYSQL_ROOT_PASSWORD que viene exportada desde el Makefile
    until docker exec "$container_name" mysqladmin ping -u root -p"${MYSQL_ROOT_PASSWORD}" --silent; do
        echo -n "."
        sleep 1
    done
    
    echo -e " ${GREEN}¡LISTO!${NC}"
}

# Ejecutamos la validación para ambos contenedores
check_mysql "db_oltp"
check_mysql "db_dw"

echo -e "${GREEN}Ambas bases de datos están operativas. Procediendo con la inyección.${NC}"