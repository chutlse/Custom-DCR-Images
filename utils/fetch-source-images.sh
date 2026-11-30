#!/usr/bin/env sh

for suffix in "" "-gpu"; do
  docker pull "nexus.arkhn.io/arkhn/debian-kubevirt:latest$suffix"
  docker create --name source "nexus.arkhn.io/arkhn/debian-kubevirt:latest$suffix" dummy-command
  docker cp "source:/disk/image$suffix.qcow2" .
  docker rm source
  docker rmi "nexus.arkhn.io/arkhn/debian-kubevirt:latest$suffix"
done
