#!/bin/bash

# Carpeta donde se crean los archivos de prueba
LOG_PATH="$HOME/traffic_files"
mkdir -p "$LOG_PATH"

# Generar 5 archivos y enviarlos a Nginx
for i in {1..5}; do
    FILENAME="file_$RANDOM.txt"
    echo "Contenido de prueba para $FILENAME" > "$LOG_PATH/$FILENAME"
    
    # Se envía el archivo a Nginx
    curl -s -F "file=@$LOG_PATH/$FILENAME" "http://localhost:8080/upload?filename=$FILENAME"
    
    echo "Archivo $FILENAME enviado a Nginx"
    sleep 1
done
