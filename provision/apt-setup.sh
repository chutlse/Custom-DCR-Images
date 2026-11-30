#!/bin/bash
set -euo pipefail

# Backup du dossier apt configuré par Arkhn, qui configure apt pour utiliser leur proxy
cp -a /etc/apt /root/.apt-original-backup

# Ajout des sources apt debian
CODENAME=$(. /etc/os-release && echo "${VERSION_CODENAME}")
cat > /etc/apt/sources.list <<EOF
deb http://deb.debian.org/debian ${CODENAME} main
deb http://deb.debian.org/debian ${CODENAME}-updates main
deb http://deb.debian.org/debian-security ${CODENAME}-security main
EOF
rm -f /etc/apt/sources.list.d/*

apt-get update
