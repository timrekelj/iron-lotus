#!/bin/sh
# Steam needs the raw .app, not the .dmg Godot exports.
# Exports: Godot macOS preset -> iron_lotus.dmg (this folder), then run this before uploading.
set -e
cd "$(dirname "$0")"

rm -rf content/mac
mkdir -p content/mac
hdiutil attach -nobrowse -readonly -quiet iron_lotus.dmg -mountpoint /tmp/ironlotus_dmg
cp -R /tmp/ironlotus_dmg/*.app content/mac/
hdiutil detach -quiet /tmp/ironlotus_dmg

echo "Extracted:" && ls content/mac/
