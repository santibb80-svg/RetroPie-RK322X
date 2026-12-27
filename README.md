# RetroPie-RK322X

Plantilla experimental para TV Box Rockchip RK322X.

## Configuración de compilación
- Armbian `rk322x-box`
- Debian 13 Trixie
- Kernel `current` (sin fijar versión)
- ARMHF según el soporte de la placa
- Minimal, sin escritorio
- Docker únicamente en GitHub Actions
- Sin drivers Wi-Fi externos; se conserva el soporte/firmware de Armbian.

## Estado de esta primera plantilla
Prepara el workflow y una base Armbian personalizada. Instala herramientas de diagnóstico, SSH, crea el usuario `retropie` y descarga RetroPie-Setup.

**Aún NO instala el conjunto completo de emuladores ni configura el inicio automático de EmulationStation.** Esta compilación inicial es una base de integración, no una imagen final lista para usar. Hay que validar los paquetes RetroPie que compilan en Debian Trixie ARMHF y el backend gráfico antes de automatizar la instalación completa.

## Ejecutar
1. Sube estos archivos al repositorio `santibb80-svg/RetroPie-RK322X`.
2. Abre GitHub > Actions > Build RetroPie RK322X.
3. Pulsa Run workflow.
4. Al finalizar, consulta el Release y descarga la imagen y sus checksums.

## Compatibilidad
Los TV Box RK322X pueden variar en placa, RAM, eMMC/NAND, Wi-Fi, Ethernet, HDMI, Device Tree y bootloader. Que arranque en un MXQ Pro 4K no garantiza que funcione en todas las variantes. Probar primero desde microSD sin modificar el almacenamiento interno.

Validar arranque, HDMI, audio, Ethernet, USB/mandos, almacenamiento y SSH. No se incluyen ROMs ni BIOS protegidas por derechos de autor.
