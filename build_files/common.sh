#!/bin/bash

set -ouex pipefail

# Install yazi from copr
#
dnf5 -y copr enable lihaohong/yazi
dnf5 -y install yazi
dnf5 -y copr disable lihaohong/yazi
