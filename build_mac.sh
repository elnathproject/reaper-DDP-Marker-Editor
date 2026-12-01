#!/bin/bash
# Builds reaper_ddpedit_64.dylib for macOS as a universal binary (Apple Silicon + Intel),
# signed ad hoc. Needs only the Xcode command line tools.
# Output: build/reaper_ddpedit_64.dylib, to copy into
# ~/Library/Application Support/REAPER/UserPlugins/ (quit REAPER first).
set -e
cd "$(dirname "$0")/reaper_ddp_marker_editor"
mkdir -p ../build
for arch in arm64 x86_64; do
  min=11.0; [ "$arch" = x86_64 ] && min=10.13
  make clean >/dev/null 2>&1 || true
  make EXTRA_CFLAGS="-arch $arch -mmacosx-version-min=$min"
  mv reaper_ddpedit.dylib "../build/$arch.dylib"
done
make clean >/dev/null 2>&1 || true
lipo -create ../build/arm64.dylib ../build/x86_64.dylib -output ../build/reaper_ddpedit_64.dylib
rm ../build/arm64.dylib ../build/x86_64.dylib
codesign -s - -f ../build/reaper_ddpedit_64.dylib
lipo -archs ../build/reaper_ddpedit_64.dylib
