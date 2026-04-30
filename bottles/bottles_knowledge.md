# CHRISTITUS - BIBLIOTECA DE CONOCIMIENTO: BOTTLES & WINE
# Fuente de verdad interna del agente. Consultar antes de modificar cualquier configuración.

## 1. ESTRUCTURA DE BOTTLES

Bottles guarda todo en:
  ~/.local/share/bottles/bottles/<NombreDelBottle>/

Archivos clave dentro de cada bottle:
  - bottle.yml        → configuración principal del bottle (NO editar manualmente)
  - drive_c/          → sistema de archivos Windows simulado
  - drive_c/users/<user>/AppData/  → datos de la app instalada
  - drive_c/Program Files/         → instalaciones de 32bit
  - drive_c/Program Files (x86)/   → instalaciones de 64bit

## 2. RUNNERS DISPONIBLES Y CUÁNDO USARLOS

| Runner       | Uso ideal                              |
|-------------|----------------------------------------|
| wine-stable  | Apps de oficina simples                |
| wine-ge      | Apps con mejor compatibilidad, Navicat |
| soda         | Apps Steam (no para uso general)       |
| caffe        | Default Bottles, buena compatibilidad  |
| proton-ge    | Juegos de Steam                        |

REGLA: Para apps de escritorio (Navicat, Office, etc) → wine-ge o caffe
       Para juegos → proton-ge

## 3. COMPONENTES Y CUÁNDO ACTIVARLOS

DXVK:
  - QUÉ ES: Traduce DirectX a Vulkan (mejor rendimiento en juegos)
  - CUÁNDO SÍ: Juegos con DirectX 9/10/11
  - CUÁNDO NO: Apps de oficina, bases de datos, tools como Navicat
  - NAVICAT: DESACTIVAR DXVK — no necesita GPU, solo causa problemas

VKD3D:
  - QUÉ ES: Traduce DirectX 12 a Vulkan
  - CUÁNDO SÍ: Juegos con DX12
  - CUÁNDO NO: Casi todo lo demás

ESYNC/FSYNC:
  - QUÉ ES: Mejoran el rendimiento de sincronización del kernel
  - CUÁNDO SÍ: Siempre, si el kernel lo soporta (Linux 5.16+)
  - CÓMO VERIFICAR: `uname -r`

## 4. DEPENDENCIAS COMUNES (winetricks)

Para instalar dentro de Bottles: Preferencias → Dependencias

| Dependencia     | Para qué sirve                          |
|----------------|------------------------------------------|
| vcredist2019   | Visual C++ Runtime — casi siempre necesario |
| vcredist2022   | Versión más nueva de VC++ runtime       |
| dotnet48       | .NET Framework 4.8 — muchas apps lo requieren |
| dotnet6        | .NET 6 moderno                           |
| corefonts      | Fuentes básicas de Windows               |
| msxml6         | XML runtime — necesario para algunos DBs |
| mfc140         | MFC runtime para apps antiguas           |

PARA NAVICAT específicamente:
  1. vcredist2019 o vcredist2022
  2. dotnet48
  3. corefonts
  4. msxml6 (si hay errores de XML)

## 5. ERRORES COMUNES Y SOLUCIONES

ERROR: "Failed to load DLL"
  CAUSA: Falta dependencia (vcredist, dotnet)
  SOLUCIÓN: Instalar la dependencia faltante en el bottle

ERROR: "Application crashed on startup"
  CAUSA: Incompatibilidad con runner o DXVK
  SOLUCIÓN: Probar con diferente runner (wine-ge), desactivar DXVK

ERROR: "Screen is black / no display"
  CAUSA: DXVK mal configurado, o falta libvulkan
  SOLUCIÓN: Desactivar DXVK, verificar: `vulkaninfo`

ERROR: "Cannot connect to X server"
  CAUSA: Problema con Wayland/X11
  SOLUCIÓN: Ejecutar con DISPLAY=:0 o usar XWayland

ERROR: "Wine prefix version mismatch"
  CAUSA: Bottle creado con versión distinta de Wine
  SOLUCIÓN: Recrear el bottle con el runner correcto

ERROR en NAVICAT: "Licensing error" o se cierra al abrir
  CAUSA: Navicat verifica licencia; en Wine puede fallar la verificación
  SOLUCIÓN: Usar versión de prueba oficial, o verificar los logs de Wine

## 6. COMANDOS ÚTILES PARA DIAGNÓSTICO

# Ver versión de Wine en un bottle
bottles-cli run -b NombreBottle -e "wine --version"

# Listar bottles disponibles
bottles-cli list bottles

# Ejecutar un exe en un bottle específico
bottles-cli run -b NombreBottle -e navicat.exe

# Ver logs de Wine (MUY ÚTIL para errores)
WINEDEBUG=+all wine programa.exe 2>&1 | tee /tmp/wine_debug.log

# Verificar si Vulkan funciona
vulkaninfo | head -30

# Verificar si DXVK está activo
ls ~/.local/share/bottles/bottles/TuBottle/drive_c/windows/system32/d3d11.dll

## 7. FLUJO RECOMENDADO PARA NUEVA APP

1. Crear bottle nuevo (nunca reutilizar el de otra app)
2. Elegir runner apropiado (wine-ge para apps de escritorio)
3. Desactivar DXVK si no es juego
4. Instalar dependencias en orden: vcredist → dotnet → corefonts → específicas
5. Instalar el .exe
6. Probar y verificar logs si falla
7. Si funciona → GUARDAR CONFIG en /configs/ con el script de configuración

## 8. SOBRE NAVICAT EN LINUX

Navicat Premium es un gestor de bases de datos para Windows.
Estado de compatibilidad: FUNCIONA con configuración correcta.

Alternativas nativas de Linux (por si no funciona):
  - DBeaver (gratuito, open source, excelente)
  - DataGrip (JetBrains, de pago)
  - TablePlus (freemium)

Pasos probados para Navicat:
  1. Bottle con wine-ge-proton o caffe
  2. Sin DXVK, sin VKD3D
  3. Con ESYNC activado
  4. Dependencias: vcredist2019, dotnet48, corefonts
  5. Instalar Navicat .exe normalmente
  6. Si hay error de licencia: usar versión de prueba de 14 días
