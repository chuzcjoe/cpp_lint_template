#!/usr/bin/env bash
# Configures, builds, and runs the project. This is the single entry point
# for all compilation and execution.
set -euo pipefail

BUILD_DIR="build"
JOBS="$(command -v nproc > /dev/null 2>&1 && nproc || sysctl -n hw.ncpu)"

cmake -S . -B "$BUILD_DIR" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build "$BUILD_DIR" -j"$JOBS"

echo "----------------------------------------"
echo "Running main"
echo "----------------------------------------"
"$BUILD_DIR/main"
