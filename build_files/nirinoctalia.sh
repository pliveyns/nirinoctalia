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

dnf5 config-manager setopt "terra*".enabled=0

systemctl enable greetd.service
