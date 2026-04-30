# CHRISTITUS - GUÍA DE TROUBLESHOOTING Y DIAGNÓSTICO
# Cuando algo falle, este archivo es el primer lugar donde buscar.

## PROTOCOLO DE DIAGNÓSTICO (seguir en orden)

### PASO 1: Identificar el tipo de error
- ¿La app no abre en absoluto? → Sección A
- ¿La app abre pero falla adentro? → Sección B  
- ¿Hay error de visual / pantalla negra? → Sección C
- ¿Error de red / base de datos? → Sección D
- ¿Problema de rendimiento lento? → Sección E

---

## A. APP NO ABRE EN ABSOLUTO

### A1. Verificar que el bottle existe
```bash
ls ~/.local/share/bottles/bottles/
# o si usas Flatpak:
ls ~/.var/app/com.usebottles.bottles/data/bottles/bottles/
```

### A2. Revisar logs de Bottles
- En la GUI: Menú → Preferencias → Logs
- O buscar en: ~/.local/share/bottles/bottles/TuBottle/

### A3. Ejecutar con logs de Wine
```bash
WINEDEBUG=err+all,warn+module bottles-cli run -b TuBottle -e tu_programa.exe 2>&1 | tee /tmp/christitus_debug.log
```

### A4. Buscar en el log
Palabras clave críticas en el log:
- "err:module" → falta una DLL / dependencia
- "err:seh" → crash del programa (bug en Wine o incompatibilidad)
- "fixme:ver" → versión de Windows no configurada correctamente
- "err:ole" → problema con COM/ActiveX

---

## B. APP ABRE PERO FALLA INTERNAMENTE

### B1. Verificar dependencias instaladas
En Bottles → Tu bottle → Dependencias → ver cuáles están

### B2. Cambiar versión de Windows simulada
En Bottles → Tu bottle → Configuración → Sistema Windows
Probar: Windows 10 → Windows 7 → Windows XP (en ese orden)

### B3. Revisar si necesita redistributables específicos
Buscar en internet: "[nombre app] wine dependencies"
Sitio de referencia: https://www.winehq.org/appdb

---

## C. PROBLEMAS VISUALES (pantalla negra, sin ventana)

### C1. Verificar DXVK
Si DXVK está activo y la app no es un juego → DESACTIVARLO

### C2. Verificar Vulkan
```bash
vulkaninfo 2>&1 | head -20
# Si hay error → instalar: sudo pacman -S vulkan-icd-loader (Arch)
#                          sudo apt install libvulkan1 (Ubuntu/Debian)
```

### C3. Problema con Wayland
```bash
# Forzar X11 para Bottles
export GDK_BACKEND=x11
flatpak run com.usebottles.bottles
```

### C4. Modo virtual desktop
En Bottles → Tu bottle → Pantalla → Activar "Virtual Desktop"
Configurar resolución: 1920x1080

---

## D. ERRORES DE RED / BASE DE DATOS (específico Navicat)

### D1. Navicat no puede conectar a la BD
- Verificar que el firewall permite la conexión
- En Wine, localhost = 127.0.0.1 (usar IP, no hostname)
- Puerto: MySQL 3306, PostgreSQL 5432, SQL Server 1433

### D2. Error de SSL en conexión
- Desactivar SSL en la conexión de Navicat
- O copiar certificados SSL al bottle: drive_c/

### D3. Driver no encontrado
- MySQL: instalar "mysqlconnector" en Bottles → Dependencias
- ODBC: instalar "mdac28" en Bottles → Dependencias

---

## E. RENDIMIENTO LENTO

### E1. Verificar ESYNC/FSYNC
```bash
# Verificar soporte del kernel
ulimit -Hn
# Si el número es bajo (< 524288):
echo "* hard nofile 524288" | sudo tee -a /etc/security/limits.conf
```

### E2. Para apps de escritorio (no juegos)
- DXVK: DESACTIVADO (consume recursos innecesarios)
- VKD3D: DESACTIVADO
- ESYNC: ACTIVADO

### E3. Governors de CPU
```bash
# Ver governor actual
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
# Cambiar a performance
echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
```

---

## CUANDO NADA FUNCIONA

1. Buscar en WineHQ AppDB: https://appdb.winehq.org/
2. Buscar en ProtonDB (para compatibilidad Wine-GE): https://www.protondb.com/
3. Buscar en Reddit: r/linux_gaming, r/wine_gaming
4. Buscar en GitHub Issues de Bottles: https://github.com/bottlesdevs/Bottles/issues

## CÓMO REPORTAR UN PROBLEMA

Información necesaria para pedir ayuda:
```bash
# Generar reporte del sistema
echo "=== SISTEMA ===" && uname -a
echo "=== WINE ===" && wine --version 2>/dev/null
echo "=== VULKAN ===" && vulkaninfo 2>/dev/null | head -5
echo "=== GPU ===" && lspci | grep -i vga
echo "=== BOTTLES ===" && flatpak info com.usebottles.bottles 2>/dev/null | head -5
```
