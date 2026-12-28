# RetroPie-RK322X

Imagen experimental para TV Box Rockchip RK322X / MXQ Pro 4K.

## Objetivo

- Debian 13 Trixie, ARMHF (32 bits).
- Armbian para la placa `rk322x-box`, kernel `current`.
- Sistema minimal, sin escritorio.
- Docker solo en los servidores de GitHub Actions; no se instala Docker en Linux Mint.
- Se conserva el soporte Wi-Fi y firmware incluido en Armbian. No se añaden drivers Wi-Fi externos.
- El objetivo final es arrancar directamente en EmulationStation, después de validar la salida gráfica.

## Estado de integración

La primera compilación produjo una imagen base Armbian. La siguiente etapa integra una prueba de los componentes esenciales:

- RetroArch.
- EmulationStation.
- Un núcleo libretro de referencia: FCEUmm para NES.

Esta compilación **todavía no es la imagen final completa**: no incluye todos los emuladores opcionales y no activa el inicio automático de EmulationStation. SSH permanece habilitado para administración remota. No se incluyen ROMs ni BIOS.

Se instala por etapas para validar primero que RetroPie compila en Debian Trixie ARMHF y que el perfil gráfico KMS/GLES es viable en RK322X. Tras comprobar el resultado, se ampliará la selección de emuladores y, una vez probados HDMI y mandos, se activará el arranque automático.

## Compilar

1. Abre **Actions**.
2. Selecciona **Build RetroPie RK322X**.
3. Pulsa **Run workflow**.
4. Revisa los logs y espera a que termine.
5. Descarga la imagen desde **Releases** solo cuando la compilación termine correctamente.

## Validación física

Probar desde microSD antes de modificar el almacenamiento interno:

- Arranque y salida HDMI.
- Resolución y aceleración gráfica.
- Audio.
- Ethernet y SSH.
- USB y mandos.
- Almacenamiento y reinicios.

Las TV Box RK322X pueden variar en placa, RAM, eMMC/NAND, Wi-Fi, Ethernet, HDMI, Device Tree y bootloader. Que funcione en una MXQ Pro 4K no garantiza compatibilidad universal.

## Legal

No se incluyen ROMs ni BIOS protegidas por derechos de autor. RetroPie y sus componentes mantienen sus respectivas licencias. Consulta las condiciones del proyecto RetroPie antes de redistribuir imágenes.
