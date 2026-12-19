#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
out=build/pack/metal
mkdir -p "$out"
flags=(-arch arm64 -mmacosx-version-min=14.0 -std=c++20 -fobjc-arc -O2 -framework Metal -framework Foundation)
shader=native/lumen.metal
rm -f "$out/lumen.metallib" "$out/lumen.metal"
cp "$shader" "$out/"
if xcrun --find metal >/dev/null 2>&1 && xcrun --find metallib >/dev/null 2>&1; then
    xcrun -sdk macosx metal -std=metal3.1 -c "$shader" -o build/lumen.air
    shader="$out/lumen.metallib"
    xcrun -sdk macosx metallib build/lumen.air -o "$shader"
else
    xcrun clang++ "${flags[@]}" native/Archive.mm -o build/archive
    build/archive "$shader" "$out/lumen.metallib"
    shader="$out/lumen.metallib"
fi
xcrun clang++ "${flags[@]}" native/Smoke.mm -o build/triangle
build/triangle "$shader"
cp pack/lumenstone.json build/pack/
mkdir -p build/shaderpacks
archive=$(mktemp -d build/shaderpacks/pack.XXXXXXXX)
trap 'rm -f "$archive/Lumenstone.zip" && rmdir "$archive"' EXIT
target="$PWD/$archive/Lumenstone.zip"
(
    cd build/pack
    zip -Xq "$target" lumenstone.json metal/lumen.metal metal/lumen.metallib
)
mv "$target" build/shaderpacks/Lumenstone.zip
