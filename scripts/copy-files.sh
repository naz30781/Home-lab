#!/bin/bash

SRC_DIR="/home/nazim/Downloads"
DST_DIR="/var/lib/libvirt/images"
EXT="iso"

mkdir -p "$DST_DIR"

cp -n "$SRC_DIR"/*."$EXT" "$DST_DIR"/ 2>/dev/null || echo "Подходящих файлов не найдено"
