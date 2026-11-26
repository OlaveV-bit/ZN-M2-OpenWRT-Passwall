#!/bin/bash
set -euo pipefail

cd openwrt/bin/targets/*/*
rm -rf packages
echo "FIRMWARE=$PWD" >> "$GITHUB_ENV"

mkdir -p /tmp/release-firmware

for f in *; do
  [ -f "$f" ] && cp "$f" /tmp/release-firmware/
done

echo "Release firmware files:"
ls -la /tmp/release-firmware/
