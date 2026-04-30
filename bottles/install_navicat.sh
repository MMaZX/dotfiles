#!/bin/bash
# Script reproducible para instalar y configurar Navicat Premium 17 en Bottles (Flatpak).
# Este script está diseñado según las mejores prácticas definidas en bottles_knowledge.md

set -e

BOTTLE_NAME="Navicat"
echo "Por favor, proporciona las rutas y preferencias para la instalación."
read -e -p "Ruta del instalador de Navicat (.exe): " INSTALLER_PATH
read -e -p "Ruta del archivo crack (.7z): " CRACK_ARCHIVE
read -e -p "Escala de la interfaz (1 para normal, 1.25, 1.5, etc) [1]: " UI_SCALE
UI_SCALE=${UI_SCALE:-1}

if [ ! -f "$INSTALLER_PATH" ] || [ ! -f "$CRACK_ARCHIVE" ]; then
    echo "Error: Una o ambas rutas no son válidas o no existen."
    exit 1
fi

FLATPAK_BOTTLES_DIR="$HOME/.var/app/com.usebottles.bottles/data/bottles/bottles/$BOTTLE_NAME"
NAVICAT_INSTALL_DIR="$FLATPAK_BOTTLES_DIR/drive_c/Program Files/PremiumSoft/Navicat Premium 17"

echo "======================================================"
echo "Iniciando instalación automatizada de Navicat en Bottles"
echo "======================================================"

echo "[1/8] Creando el Bottle '$BOTTLE_NAME'..."
flatpak run --command=bottles-cli com.usebottles.bottles new --bottle-name "$BOTTLE_NAME" --environment application --arch win64

echo "[2/8] Optimizando la configuración (Usando runner wine-ge/proton y Desactivando DXVK)..."
# Desactivamos DXVK y usamos runner wine-ge (o similar compatible) para mayor estabilidad
flatpak run --command=bottles-cli com.usebottles.bottles edit -b "$BOTTLE_NAME" --runner wine-ge --params dxvk:false

# Para garantizar que el sandbox de Flatpak pueda acceder al instalador,
# lo copiamos directamente al entorno de sistema de archivos virtual de Wine (drive_c)
TEMP_INSTALLER_DIR="$FLATPAK_BOTTLES_DIR/drive_c/TempSetup"
mkdir -p "$TEMP_INSTALLER_DIR"

echo "[3/8] Preparando el instalador..."
cp "$INSTALLER_PATH" "$TEMP_INSTALLER_DIR/"
INSTALLER_NAME=$(basename "$INSTALLER_PATH")

echo "[4/8] Ejecutando instalación silenciosa (/S)..."
# Se ejecuta el instalador usando el parámetro /S para evitar la interfaz gráfica interactiva
flatpak run --command=bottles-cli com.usebottles.bottles run -b "$BOTTLE_NAME" -e "$TEMP_INSTALLER_DIR/$INSTALLER_NAME" --args-replace "/S"

echo "[5/8] Extrayendo y aplicando el Crack..."
TEMP_CRACK_DIR="$FLATPAK_BOTTLES_DIR/drive_c/TempCrack"
mkdir -p "$TEMP_CRACK_DIR"

# Extraemos el 7z asumiendo que 7z está instalado en el host
7z x "$CRACK_ARCHIVE" -o"$TEMP_CRACK_DIR" -y > /dev/null

# Reemplazamos el navicat.exe y la librería en el directorio de instalación
cp "$TEMP_CRACK_DIR"/* "$NAVICAT_INSTALL_DIR/"

echo "[6/8] Instalando fuentes personalizadas (CascadiaCode)..."
FONTS_DIR="$HOME/dotfiles/fonts/CascadiaCode"
if [ -d "$FONTS_DIR" ]; then
    cp "$FONTS_DIR"/*.ttf "$FLATPAK_BOTTLES_DIR/drive_c/windows/Fonts/" 2>/dev/null || true
    echo "Fuentes instaladas en el entorno virtual."
else
    echo "Advertencia: No se encontró el directorio de fuentes $FONTS_DIR"
fi

echo "[7/8] Añadiendo Navicat a los atajos de la interfaz gráfica..."
flatpak run --command=bottles-cli com.usebottles.bottles add -b "$BOTTLE_NAME" -n "Navicat" -p "$NAVICAT_INSTALL_DIR/navicat.exe"

echo "[8/8] Ajustando la escala de la interfaz a $UI_SCALE..."
DPI=$(awk "BEGIN {print int(96 * $UI_SCALE)}")
flatpak run --command=bottles-cli com.usebottles.bottles run -b "$BOTTLE_NAME" -e "reg" --args-replace "add \"HKCU\Control Panel\Desktop\" /v LogPixels /t REG_DWORD /d $DPI /f" > /dev/null 2>&1 || true

echo "Limpiando archivos temporales..."
rm -rf "$TEMP_INSTALLER_DIR"
rm -rf "$TEMP_CRACK_DIR"

echo "======================================================"
echo "¡Navicat instalado y configurado correctamente!"
echo "Nota: Si experimentas problemas, instala vcredist2019, dotnet48 y corefonts desde las dependencias de la GUI de Bottles."
echo "======================================================"
