#!/bin/bash
set -euo pipefail

/tmp/pack/apt-setup.sh

# Fond d'écran
install -m 644 /tmp/pack/background.jpg /usr/share/backgrounds/background.jpg
ln -sfn /usr/share/backgrounds/background.jpg /usr/share/images/desktop-base/desktop-background # On remplace le symlink par défaut pour pointer vers notre image

# Installation d'outils supplémentaires
apt-get install --yes htop bat

# Scripts de cleanup
install -m 755 /tmp/pack/apt-teardown.sh /usr/local/sbin/apt-teardown.sh
install -m 755 /tmp/pack/cleanup.sh /usr/local/sbin/packer-cleanup.sh
