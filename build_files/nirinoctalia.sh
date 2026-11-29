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

dnf5 config-manager setopt terra.enabled=1 terra-extras.enabled=1

dnf5 -y install --setopt=install_weak_deps=False \
  noctalia \
  luciole-nightly \
  noctalia-greeter
