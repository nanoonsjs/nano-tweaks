#!/bin/bash
# Builds NanoMirror.app next to this script. Needs Xcode Command Line Tools (xcode-select --install).
set -euo pipefail
cd "$(dirname "$0")"

APP="NanoMirror.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

echo "Compiling (this takes a minute)…"
swiftc -O -wmo -swift-version 5 -parse-as-library -target "$(uname -m)-apple-macos13" \
  Sources/*.swift \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework CoreMedia -framework VideoToolbox \
  -framework Network -framework CryptoKit -framework UniformTypeIdentifiers -framework Combine \
  -o "$APP/Contents/MacOS/NanoMirror"

if command -v iconutil >/dev/null && [ -f Resources/AppIcon.png ]; then
  ICONSET="$(mktemp -d)/AppIcon.iconset"
  mkdir -p "$ICONSET"
  for size in 16 32 128 256 512; do
    sips -z $size $size Resources/AppIcon.png --out "$ICONSET/icon_${size}x${size}.png" >/dev/null
    sips -z $((size * 2)) $((size * 2)) Resources/AppIcon.png --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null
  done
  iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"
fi

cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleIdentifier</key><string>local.nano.nanomirror</string>
  <key>CFBundleName</key><string>NanoMirror</string>
  <key>CFBundleDisplayName</key><string>NanoMirror</string>
  <key>CFBundleExecutable</key><string>NanoMirror</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>0.1</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>LSMinimumSystemVersion</key><string>13.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSPrincipalClass</key><string>NSApplication</string>
  <key>NSLocalNetworkUsageDescription</key><string>NanoMirror finds and connects to your iPhone on this Wi-Fi.</string>
  <key>NSBonjourServices</key><array><string>_nanomirror._tcp</string></array>
</dict>
</plist>
PLIST

codesign --force --deep -s - "$APP" >/dev/null 2>&1 || true
echo "Done: $(pwd)/$APP"
