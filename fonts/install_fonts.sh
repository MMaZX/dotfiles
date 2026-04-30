#!/bin/bash

# 1. Definir la carpeta de destino para el usuario actual
# DESTINO="$HOME/.local/share/fonts"
DESTINO="/usr/local/share/fonts"

# 2. Crear la carpeta si no existe
mkdir -p "$DESTINO"

echo "Copiando fuentes desde el directorio actual a $DESTINO..."

# 3. Buscar y copiar archivos de fuentes (ttf, otf)
# Esto busca en la carpeta actual y subcarpetas
find . -type f \( -name "*.ttf" -o -name "*.otf" \) -exec cp {} "$DESTINO" \;

# 4. Refrescar la caché de fuentes del sistema
echo "Actualizando la caché de fuentes..."
fc-cache -f -v

echo "¡Listo! Fuentes instaladas correctamente."
