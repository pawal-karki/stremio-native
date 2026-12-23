#!/bin/sh
# Wrap the release binary in "Stremio Native.app". Run after `cargo build --release`.
# ponytail: links Homebrew's dylibs, so the app only runs on Macs that have them.
# Copy them into Contents/Frameworks (dylibbundler) if it ever needs to be shared.
set -eu
cd "$(dirname "$0")/.."
app="target/release/Stremio Native.app"
version=$(sed -n 's/^version = "\(.*\)"/\1/p' app/Cargo.toml | head -1)
tmp=$(mktemp -d)
mkdir "$tmp/icon.iconset"
for s in 16 32 128 256 512; do
    sips -z $s $s app/assets/app.ico -s format png --out "$tmp/icon.iconset/icon_${s}x$s.png" >/dev/null
    d=$((s * 2))
    sips -z $d $d app/assets/app.ico -s format png --out "$tmp/icon.iconset/icon_${s}x$s@2x.png" >/dev/null
done
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
iconutil -c icns "$tmp/icon.iconset" -o "$app/Contents/Resources/app.icns"
rm -rf "$tmp"
cp target/release/stremio-native "$app/Contents/MacOS/"
# LSEnvironment: Finder launches don't get Homebrew on PATH (ffmpeg).
cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Stremio Native</string>
<key>CFBundleIdentifier</key><string>local.stremio-native</string>
<key>CFBundleExecutable</key><string>stremio-native</string>
<key>CFBundleIconFile</key><string>app</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>CFBundleVersion</key><string>$version</string>
<key>NSHighResolutionCapable</key><true/>
<key>LSEnvironment</key><dict><key>PATH</key><string>/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin</string></dict>
</dict></plist>
PLIST
# Set CODESIGN_IDENTITY to a real certificate so Keychain stops asking after each rebuild.
codesign --force --sign "${CODESIGN_IDENTITY:--}" "$app"
echo "$app"
