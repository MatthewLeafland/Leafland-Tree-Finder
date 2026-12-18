#!/usr/bin/env bash
# Puts the Tree Finder icon into the generated Android project.
set -euo pipefail
RES=android/app/src/main/res
rm -rf "$RES"/mipmap-anydpi-v26   # use the plain PNG icons, not Capacitor's adaptive placeholder
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  mkdir -p "$RES/mipmap-$d"
  cp "android-assets/icons/$d.png"       "$RES/mipmap-$d/ic_launcher.png"
  cp "android-assets/icons/${d}_round.png" "$RES/mipmap-$d/ic_launcher_round.png"
  cp "android-assets/icons/$d.png"       "$RES/mipmap-$d/ic_launcher_foreground.png"
done
# splash screens
for f in android-assets/splash/*.png; do
  d=$(basename "$f" .png)
  cp "$f" "$RES/$d/splash.png"
done
