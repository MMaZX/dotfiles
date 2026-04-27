#!/bin/bash
# Este script instala Zsh, Oh My Zsh, Powerlevel10k y plugins, y copia tu .zshrc
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "🚀 Iniciando instalación de Zsh y componentes..."

# 1. Verificar Zsh
if ! command -v zsh &> /dev/null; then
    echo "❌ Zsh no está instalado. Por favor, instálalo primero (ej. sudo apt install zsh)."
    exit 1
fi

# 2. Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "📦 Instalando Oh My Zsh..."
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
    echo "✅ Oh My Zsh ya está instalado."
fi

# 3. Powerlevel10k
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
    echo "📦 Instalando Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
else
    echo "✅ Powerlevel10k ya está instalado."
fi

# 4. Plugins
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "📦 Instalando zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
    echo "✅ zsh-autosuggestions ya está instalado."
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-completions" ]; then
    echo "📦 Instalando zsh-completions..."
    git clone https://github.com/zsh-users/zsh-completions "$ZSH_CUSTOM/plugins/zsh-completions"
else
    echo "✅ zsh-completions ya está instalado."
fi

# 5. Copiar configuración
echo "📄 Restaurando archivos de configuración de Zsh..."
cp "$DIR/.zshrc" ~/.zshrc
if [ -f "$DIR/.p10k.zsh" ]; then
    cp "$DIR/.p10k.zsh" ~/.p10k.zsh
fi

echo "✅ Instalación de Zsh completada."
echo "💡 Recuerda cambiar tu shell por defecto ejecutando: chsh -s \$(which zsh)"
