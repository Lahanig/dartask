#!/usr/bin/env bash
set -e

mkdir -p build
OUT_DIR=$(realpath build)

TMP_DIR=$(mktemp -d /tmp/dartask-pkg.XXXXXX)
trap 'rm -rf "$TMP_DIR"' EXIT

cp PKGBUILD "$TMP_DIR/"
cd "$TMP_DIR"

PKGDEST="$OUT_DIR" makepkg -si
