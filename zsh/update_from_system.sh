#!/bin/bash
# Este script actualiza los archivos en dotfiles con los de tu sistema
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "🔄 Actualizando copia de Zsh en dotfiles..."
cp ~/.zshrc "$DIR/.zshrc"
if [ -f ~/.p10k.zsh ]; then
    cp ~/.p10k.zsh "$DIR/.p10k.zsh"
fi
echo "✅ Configuración de Zsh actualizada en $DIR"
