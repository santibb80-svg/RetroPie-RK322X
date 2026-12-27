#!/bin/bash
set -euo pipefail
RELEASE="${1:-unknown}"
LINUXFAMILY="${2:-unknown}"
BOARD="${3:-unknown}"
echo "[RetroPie-RK322X] Customizing ${BOARD} (${RELEASE})"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends ca-certificates curl wget git dialog openssh-server sudo joystick evtest alsa-utils xinit xserver-xorg xserver-xorg-video-fbdev libsdl2-2.0-0 python3 python3-pip unzip rsync
if ! id retropie >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash retropie
fi
usermod -aG audio,video,input,plugdev,render retropie || true
systemctl enable ssh
install -d -o retropie -g retropie /opt/RetroPie-Setup
git clone --depth=1 https://github.com/RetroPie/RetroPie-Setup.git /opt/RetroPie-Setup
chown -R retropie:retropie /opt/RetroPie-Setup
install -d /etc/retropie-rk322x
cat > /etc/retropie-rk322x/build-info <<EOF
BOARD=${BOARD}
LINUXFAMILY=${LINUXFAMILY}
DEBIAN_RELEASE=${RELEASE}
RETROPIE_SETUP=/opt/RetroPie-Setup
PROFILE=experimental-bootstrap
EOF
apt-get clean
rm -rf /var/lib/apt/lists/*
echo "[RetroPie-RK322X] Base customization complete"
