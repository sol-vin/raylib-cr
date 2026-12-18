#!/usr/bin/env sh
set -e

# Compile raylib 6.0
git clone --depth 1 --branch 6.0 https://github.com/raysan5/raylib
mkdir -p raylib/build
sudo apt-get install -y cmake libasound2-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev libglu1-mesa-dev libxcursor-dev libxinerama-dev
cmake raylib -DBUILD_SHARED_LIBS=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -B raylib/build
cmake --build raylib/build
sudo make install -C raylib/build
sudo cp /usr/local/lib/libraylib.so.6.0.0 /usr/lib/libraylib.so.600
sudo ln -sf /usr/lib/libraylib.so.600 /lib/raylib.so

# Compile raygui 5.0
git clone --depth 1 --branch 5.0 https://github.com/raysan5/raygui
cp raygui/src/raygui.h raygui/src/raygui.c
gcc -c -fPIC -Iraylib/src raygui/src/raygui.c -o raygui/raygui.o -DRAYGUI_IMPLEMENTATION
sudo gcc raygui/raygui.o -shared -o /usr/local/lib/libraygui.so -DRAYGUI_IMPLEMENTATION -L/usr/local/lib -lraylib -lGL -lm -lpthread -ldl -lrt -lX11
sudo cp /usr/local/lib/libraygui.so /usr/lib/libraygui.so
sudo ln -sf /usr/lib/libraygui.so /lib/raygui.so

rm -rf raygui raylib
sudo ldconfig
