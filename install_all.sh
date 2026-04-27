#!/bin/bash
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "🌟 Bienvenido a la instalación de Dotfiles 🌟"

if [ -f "$DIR/alacritty/install.sh" ]; then
    bash "$DIR/alacritty/install.sh"
fi

echo "-----------------------------------"

if [ -f "$DIR/zsh/install.sh" ]; then
    bash "$DIR/zsh/install.sh"
fi

echo "-----------------------------------"
echo "🎉 ¡Todas las configuraciones han sido instaladas exitosamente!"
