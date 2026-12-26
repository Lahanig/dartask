#!/usr/bin/bash
set -e

mkdir -p build
dart compile exe bin/dartask.dart -o build/dt
