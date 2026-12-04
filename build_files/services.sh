#!/bin/bash

set -ouex pipefail

systemctl enable greetd.service

systemctl preset brew-setup.service
systemctl preset brew-update.timer
systemctl preset brew-upgrade.timer
