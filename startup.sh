#!/bin/bash
set -e  # Detener si hay algún error

echo "Iniciando despliegue MoonStars..."

# Actualizar pip y instalar dependencias del proyecto
echo "Instalando dependencias..."
pip install --upgrade pip
pip install -r requirements.txt

# Ejecutar migraciones automáticamente
echo "Ejecutando migraciones..."
python3 manage.py migrate

# Iniciar Gunicorn con el puerto que Azure asigna
echo "Arrancando Gunicorn..."
exec gunicorn project.wsgi:application --bind 0.0.0.0:$PORT
