#!/bin/bash
set -euo pipefail

# Suppression des drivers existants, et ré-installation d'un driver non public (pour support des vGPU à Toulouse)

export DEBIAN_FRONTEND=noninteractive

apt-get remove --autoremove --purge -y '.*nvidia.*' 2>/dev/null || true

sh /tmp/nvidia-driver.run --silent --no-questions --no-x-check --dkms --rebuild-initramfs --skip-module-load

mkdir -p /etc/nvidia/ClientConfigToken
mv /tmp/pack/gridd.conf /etc/nvidia/gridd.conf
mv /tmp/client_configuration_token.tok /etc/nvidia/ClientConfigToken/client_configuration_token.tok
