#!/usr/bin/env sh

for suffix in "" "-gpu"; do
  docker build . \
    --file "dcr$suffix.dockerfile" \
    --tag "$REGISTRY:latest$suffix" \
    --push
  # On manque d'espace disque ici - on va nettoyer entre chaque build
  docker rmi "$REGISTRY:latest$suffix"
  docker builder prune --force --all
done
