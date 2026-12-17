#!/bin/sh
# Запуск на Debian 13: sudo ./build.sh
set -e
cd "$(dirname "$0")"
apt-get update
apt-get install -y live-build
lb clean
lb config --distribution trixie \
  --archive-areas "main contrib non-free-firmware" \
  --binary-images iso-hybrid \
  --iso-volume "REDME" \
  --bootappend-live "boot=live components hostname=redme username=user locales=ru_RU.UTF-8 keyboard-layouts=us,ru keyboard-options=grp:alt_shift_toggle"
chmod +x config/hooks/normal/*.chroot config/includes.chroot/usr/local/bin/*
lb build
