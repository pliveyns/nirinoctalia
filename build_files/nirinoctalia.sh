#!/bin/bash

set -ouex pipefail

### Install Niri and Noctalia

dnf5 -y copr enable yalter/niri
dnf5 -y install niri
dnf5 -y copr disable yalter/niri

### Install Necessary Packages

dnf5 -y install \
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
