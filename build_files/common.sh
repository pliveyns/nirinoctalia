#!/bin/bash

set -ouex pipefail

# Install yazi from copr
#
dnf5 -y copr enable lihaohong/yazi
dnf5 -y install --setopt=install_weak_deps=False \
  yazi
dnf5 -y copr disable lihaohong/yazi

# Install Applications
#
dnf5 -y install \
  alacritty \
  kitty \
  cava \
  just \
  gum \
  fzf \
  zsh \
  fastfetch \
  rclone \
  jq \
  zellij \
  file-roller \
  udiskie \
  neovim \
  git \
  atuin \
  lazygit \
  chezmoi \
  zoxide
