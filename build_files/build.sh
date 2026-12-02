#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install Common Packages

/ctx/common.sh

### Install Niri and Noctalia

/ctx/nirinoctalia.sh

### Handle systemd services

/ctx/services.sh
