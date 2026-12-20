#!/bin/bash
set -eu
cd "$(dirname "$0")"
mkdir -p dist
for name in 拾帧 拾帧pro; do
  plutil -lint "src/$name.plist"
  plutil -convert binary1 -o "dist/input.shortcut" "src/$name.plist"
  shortcuts sign --mode anyone --input "dist/input.shortcut" --output "dist/$name.shortcut"
done
mv dist/input.shortcut dist/unsigned.plist
(cd dist && shasum -a 256 拾帧*.shortcut > SHA256SUMS)
