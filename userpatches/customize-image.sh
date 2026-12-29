#!/bin/bash
set -Eeuo pipefail

RELEASE="${1:-unknown}"
LINUXFAMILY="${2:-unknown}"
BOARD="${3:-unknown}"

log() { echo "[RetroPie-RK322X] $*"; }
fail() { log "ERROR: $*"; exit 1; }
trap 'rc=$?; log "ERROR: customization failed at line $LINENO (exit $rc)"; exit "$rc"' ERR

export DEBIAN_FRONTEND=noninteractive
log "Preparing ${BOARD} (${RELEASE}, ${LINUXFAMILY})"

ARCH="$(dpkg --print-architecture)"
[[ "$ARCH" == "armhf" ]] || fail "Expected Debian armhf userland, detected: $ARCH"

apt-get update
apt-get install -y --no-install-recommends \
  ca-certificates curl wget git dialog unzip xmlstarlet lsb-release \
  openssh-server sudo joystick evtest alsa-utils \
  build-essential cmake pkg-config \
  libsdl2-dev libudev-dev libxkbcommon-dev libusb-1.0-0-dev \
  libasound2-dev libfreeimage-dev libfreetype6-dev libcurl4-openssl-dev \
  libboost-system-dev libboost-filesystem-dev libboost-date-time-dev libboost-locale-dev \
  libeigen3-dev rapidjson-dev libvlc-dev libvlccore-dev vlc python3-sdl2 \
  libdrm-dev libgbm-dev libegl1-mesa-dev libgles2-mesa-dev mesa-utils \
  retroarch retroarch-assets

if ! id retropie >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash retropie
fi

for group in audio video input plugdev render; do
  getent group "$group" >/dev/null 2>&1 && usermod -aG "$group" retropie || true
done

systemctl enable ssh

if [[ ! -d /opt/RetroPie-Setup/.git ]]; then
  rm -rf /opt/RetroPie-Setup
  git clone --depth=1 https://github.com/RetroPie/RetroPie-Setup.git /opt/RetroPie-Setup
fi
chown -R retropie:retropie /opt/RetroPie-Setup

# RK322X uses a Cortex-A7 CPU. The Tinker platform profile supplies generic
# Rockchip KMS/GLES build flags; override its CPU tuning for RK322X.
run_retropie_module() {
  local module="$1"
  log "Installing RetroPie module: $module"
  __user=retropie __group=retropie __platform=tinker \
    __cpu_flags="-mcpu=cortex-a7 -mfpu=neon-vfpv4" __nodialog=1 \
    /opt/RetroPie-Setup/retropie_packages.sh "$module"
}

# RetroArch is installed from Debian's prebuilt ARMHF packages to avoid a long source build.
# EmulationStation and the selected libretro core are still built with RetroPie-Setup.
run_retropie_module emulationstation
run_retropie_module lr-fceumm

install -d -o retropie -g retropie \
  /home/retropie/RetroPie/roms/nes \
  /home/retropie/RetroPie/BIOS \
  /home/retropie/.config

mkdir -p /etc/retropie-rk322x
cat > /etc/retropie-rk322x/build-info <<EOF
BOARD=${BOARD}
LINUXFAMILY=${LINUXFAMILY}
DEBIAN_RELEASE=${RELEASE}
DEBIAN_ARCH=${ARCH}
RETROPIE_SETUP=/opt/RetroPie-Setup
RETROPIE_SETUP_COMMIT=$(git -C /opt/RetroPie-Setup rev-parse HEAD)
RETROPIE_PROFILE=core-smoke-test
RETROARCH_SOURCE=debian-trixie-armhf
RETROPIE_PLATFORM_PROFILE=tinker-kms-gles-cortex-a7
EOF

chown -R retropie:retropie /home/retropie/RetroPie
apt-get clean
rm -rf /var/lib/apt/lists/*

log "Core integration stage completed. Autostart remains disabled until display testing."
