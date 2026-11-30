#!/bin/bash
set -uo pipefail

/usr/local/sbin/apt-teardown.sh

# Suppression de l'utilisateur et fichiers temporaires créé par cloud-init pour le build
cloud-init clean --logs 2>/dev/null || true
rm --force /etc/sudoers.d/90-cloud-init-users
userdel --remove --force packer

sync
poweroff
