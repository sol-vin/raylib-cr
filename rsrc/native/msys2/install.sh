#!/usr/bin/env sh
set -e

# Install raylib
pacman -Sy "${MINGW_PACKAGE_PREFIX:+${MINGW_PACKAGE_PREFIX}-}raylib" --needed --noconfirm

# Compile raygui 5.0
git clone --depth 1 --branch 5.0 https://github.com/raysan5/raygui
mv raygui/src/raygui.h raygui/src/raygui.c
cc -c -fPIC raygui/src/raygui.c -o raygui/raygui.o -DRAYGUI_IMPLEMENTATION
cc raygui/raygui.o -shared -DRAYGUI_IMPLEMENTATION -lraylib -lm -lpthread \
  -o${MINGW_PREFIX}/bin/libraygui.dll \
  -Wl,--out-implib=${MINGW_PREFIX}/lib/libraygui.dll.a
rm -rf raygui
