#!/bin/bash

set -ouex pipefail

### Install Niri and Noctalia

dnf5 -y copr enable yalter/niri
dnf5 -y install --setopt=install_weak_deps=False \
  niri
dnf5 -y copr disable yalter/niri

### Install Necessary Packages

dnf5 -y install --setopt=install_weak_deps=False \
  libwayland-server \
  libdisplay-info \
  libseat \
  xwayland-satellite \
  xdg-utils \
  xdg-user-dirs \
  xdg-desktop-portal-gtk \
  xdg-desktop-portal-gnome \
  oo7-portal \
  pam-oo7 \
  oo7-cli \
  gnome-control-center

### Install Noctalia

# Add Terra
dnf5 -y install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release
dnf5 -y install terra-release-extras || true
#dnf5 config-manager setopt "terra*".enabled=0

dnf5 -y install --setopt=install_weak_deps=False \
  noctalia \
  luciole-nightly \
  noctalia-greeter
greetd

dnf5 config-manager setopt "terra*".enabled=0

mkdir -p /etc/greetd
cat >/etc/greetd/config.toml <<'EOF'
[terminal]
vt = 1

[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greetd"
EOF

systemctl enable greetd.service

#/usr/share/noctalia-greeter/setup_greetd_pam.sh
#rm -f /etc/pam.d/greetd.bak.noctalia.*
#grep -q 'pam_systemd.so' /etc/pam.d/greetd
