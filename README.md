<div align="center">
  <h1>✨ Mis Dotfiles ✨</h1>
  <p>Mi configuración personal para un entorno de desarrollo elegante y productivo.</p>
  
  <img src="https://img.shields.io/badge/Shell-Zsh-blue?style=for-the-badge&logo=zsh" alt="Zsh" />
  <img src="https://img.shields.io/badge/Terminal-Alacritty-orange?style=for-the-badge&logo=alacritty" alt="Alacritty" />
  <img src="https://img.shields.io/badge/Theme-Powerlevel10k-yellow?style=for-the-badge&logo=linux" alt="P10k" />
</div>

---

## 🚀 ¿Qué hay adentro?

Este repositorio contiene mis configuraciones (`dotfiles`) modulares y automatizadas. Todo está empaquetado con scripts de instalación automática para que preparar un equipo nuevo de Linux tome solo un par de segundos.

### 📦 Herramientas y tecnologías configuradas:
- **[Alacritty](https://alacritty.org/)**: Un emulador de terminal hiperrápido acelerado por GPU, con una amplia colección de temas.
- **[Zsh](https://www.zsh.org/)**: Configurado al máximo para la mejor experiencia de shell.
- **[Oh My Zsh](https://ohmyz.sh/)**: Framework para facilitar la gestión de Zsh.
- **[Powerlevel10k](https://github.com/romkatv/powerlevel10k)**: Un tema asombroso y rapidísimo que hace que la terminal luzca genial.
- **Plugins Esenciales**: 
  - `zsh-autosuggestions` (sugerencias basadas en el historial)
  - `zsh-completions` (autocompletado inteligente de comandos)
  - Soporte integrado para `git`, `nvm`, y más.

---

## 🛠️ Instalación Rápida (En un equipo nuevo)

Si quieres aplicar toda esta configuración de una vez, el script lo hará todo por ti:

```bash
# 1. Entra al directorio
cd ~/dotfiles

# 2. Ejecuta el instalador global
./install_all.sh
```

> **Nota:** El instalador no requiere intervención manual. Instalará automáticamente Oh My Zsh, clonará los repositorios necesarios para Powerlevel10k y los plugins, y copiará tus configuraciones.

---

## 📂 Estructura del Repositorio

El proyecto está dividido modularmente para mantener el orden:

```text
~/dotfiles/
├── install_all.sh                 # 🚀 Instalador maestro (Ejecuta todo)
├── alacritty/
│   ├── config/                    # Configuraciones (.toml, .yml) y temas
│   ├── install.sh                 # Aplica la configuración al sistema
│   └── update_from_system.sh      # Actualiza el repo con tu config actual
└── zsh/
    ├── .zshrc                     # Archivo base de configuración
    ├── .p10k.zsh                  # Aspecto visual del prompt
    ├── install.sh                 # Descarga e instala plugins/temas
    └── update_from_system.sh      # Actualiza el repo con tu config actual
```

---

## 🔄 ¿Cómo hacer un backup de tus cambios locales?

Si cambiaste de tema en Alacritty, añadiste un alias a `.zshrc` o modificaste colores en Powerlevel10k, guarda tus cambios en este repositorio usando sus respectivos scripts:

**Para sincronizar cambios de Alacritty:**
```bash
./alacritty/update_from_system.sh
```

**Para sincronizar cambios de Zsh:**
```bash
./zsh/update_from_system.sh
```

Luego sube todo a Github:
```bash
git add .
git commit -m "Actualizando mi configuración"
git push
```

---

<div align="center">
  <i>Construido con ❤️ y mucha automatización en Bash.</i>
</div>
