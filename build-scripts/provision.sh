#!/bin/bash
set -euo pipefail

/tmp/pack/apt-setup.sh

# Fichiers pour le fond d'écran
install -m 644 /tmp/pack/background.jpg /usr/share/backgrounds/background.jpg
install -d -m 755 /etc/xdg/xfconf/xfce-perchannel-xml
install -m 644 /tmp/pack/xfce4-desktop.xml /etc/xdg/xfconf/xfce-perchannel-xml/xfce4-desktop.xml

# Installation d'outils supplémentaires
apt-get install --yes htop bat

# Scripts de cleanup
install -m 755 /tmp/pack/apt-teardown.sh /usr/local/sbin/apt-teardown.sh
install -m 755 /tmp/pack/cleanup.sh /usr/local/sbin/packer-cleanup.sh
