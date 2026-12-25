#!/bin/bash
# Builds MobileVLCKit.xcframework (arm64 device and arm64 simulator) from the sources in this archive.
# Nothing is downloaded. Requires macOS on Apple silicon, Xcode 26.4 and about 15 GB of free space.
#   XCODE=/Applications/Xcode.app/Contents/Developer ./build.sh
# Extract the archive to a path without spaces, outside any other git repository.
set -euo pipefail
cd "$(dirname "$0")/VLCKit"
XCODE=${XCODE:-/Applications/Xcode.app/Contents/Developer}
env -i HOME="$HOME" USER="$USER" LANG=en_US.UTF-8 TMPDIR="${TMPDIR:-/tmp}" PATH=/usr/bin:/bin:/usr/sbin:/sbin \
  VLC_COMPILE_BY="${VLC_COMPILE_BY:-Utsushima}" VLC_COMPILE_HOST="${VLC_COMPILE_HOST:-localhost}" \
  DEVELOPER_DIR="$XCODE" MAKE_JOBS="${MAKE_JOBS:-8}" ./buildMobileVLCKit.sh -v -n -a aarch64
echo "Built: $PWD/build/MobileVLCKit.xcframework"
