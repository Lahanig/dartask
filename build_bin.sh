#!/usr/bin/env bash
set -e

mkdir -p build

VERSION=$(grep '^version:' pubspec.yaml | awk '{print $2}')
dart compile exe -DVERSION="$VERSION" bin/dartask.dart -o build/dt
