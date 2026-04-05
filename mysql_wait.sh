#!/bin/bash
# Carga variables del .env
export $(grep -v '^#' .env | xargs)

echo "Verificando estado del servidor MySQL..."

# Intentamos un ping. Si falla por password vacío o por el correcto, 
# igual nos dice que el proceso mysqld ya responde.
until docker exec -i mysql mysql -u root -p${MYSQL_ROOT_PASSWORD} -e "SELECT 1;" > /dev/null 2>&1
do
    echo "MySQL está iniciando procesos internos... (esperando ping)"
    sleep 2
done

echo "¡Conexión establecida exitosamente!"