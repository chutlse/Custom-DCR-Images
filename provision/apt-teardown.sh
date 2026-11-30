#!/bin/bash
set -euo pipefail

# Restaurer les sources apt in-cluster d'origine (remplacées par les dépôts officiels pendant le build)
if [ -d /root/.apt-original-backup ]; then
  rm -rf /etc/apt
  cp -a /root/.apt-original-backup /etc/apt
  rm -rf /root/.apt-original-backup
fi
