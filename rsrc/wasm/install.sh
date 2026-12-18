#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-$(pwd)/build/wasm}"
mkdir -p "$OUT_DIR"

if ! command -v emcc >/dev/null 2>&1; then
  echo "Error: emcc not found on PATH (activate emsdk first)" >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "[raylib-cr] Cross-compiling raylib 6.0 (PLATFORM_WEB) for wasm32-unknown-emscripten..."
git clone --depth 1 --branch 6.0 https://github.com/raysan5/raylib.git "$TMP_DIR/raylib"
emcmake cmake -S "$TMP_DIR/raylib" -B "$TMP_DIR/raylib-build" \
  -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
  -DCMAKE_BUILD_TYPE=Release \
  -DPLATFORM=Web \
  -DBUILD_EXAMPLES=OFF \
  -DBUILD_GAMES=OFF \
  -DBUILD_SHARED_LIBS=OFF \
  -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
  -DCMAKE_C_FLAGS="-Os -fPIC -fwasm-exceptions"
cmake --build "$TMP_DIR/raylib-build" --target raylib -j "$(nproc 2>/dev/null || echo 4)"
find "$TMP_DIR/raylib-build" -name "libraylib.a" -exec cp {} "$OUT_DIR/libraylib.a" \;

echo "[raylib-cr] Cross-compiling raygui 5.0 for wasm32-unknown-emscripten..."
git clone --depth 1 --branch 5.0 https://github.com/raysan5/raygui.git "$TMP_DIR/raygui"
cp "$TMP_DIR/raygui/src/raygui.h" "$TMP_DIR/raygui/src/raygui.c"
emcc -Os -fPIC -fwasm-exceptions -DPLATFORM_WEB -DGRAPHICS_API_OPENGL_ES2 -DRAYGUI_IMPLEMENTATION \
  -I"$TMP_DIR/raylib/src" \
  -c "$TMP_DIR/raygui/src/raygui.c" -o "$TMP_DIR/raygui.o"
emar rcs "$OUT_DIR/libraygui.a" "$TMP_DIR/raygui.o"

echo "[raylib-cr] Built WASM archives in $OUT_DIR:"
ls -lh "$OUT_DIR/libraylib.a" "$OUT_DIR/libraygui.a"
