#!/bin/bash
# Este script actualiza los archivos en dotfiles con los de tu sistema
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "🔄 Actualizando copia de Alacritty en dotfiles..."
mkdir -p "$DIR/config"
cp -r ~/.config/alacritty/* "$DIR/config/"
echo "✅ Configuración de Alacritty actualizada en $DIR/config"
