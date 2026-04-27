#!/bin/bash
# Este script instala la configuración de Alacritty en el sistema
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "🚀 Instalando configuración de Alacritty en el sistema..."
mkdir -p ~/.config/alacritty
cp -r "$DIR/config/"* ~/.config/alacritty/
echo "✅ Alacritty instalado en ~/.config/alacritty"
