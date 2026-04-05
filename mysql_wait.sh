#!/bin/bash

# Carga el archivo .env
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found"
    exit 1
fi

# Esperar hasta que MySQL esté listo
# Usamos -h 127.0.0.1 para forzar conexión TCP y evitar errores de socket
# Quitamos el espacio entre -p y la contraseña
until docker exec -i mysql mysql -h 127.0.0.1 -u root -p${MYSQL_ROOT_PASSWORD} -e "SELECT 1;" > /dev/null 2>&1
do
    echo "Esperando a que MySQL esté listo para recibir conexiones..."
    sleep 2
done

echo "MySQL está listo."