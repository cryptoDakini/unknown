#!/bin/bash
set -euo pipefail

UPSTREAM_DIR="$1"
if [ -z "$UPSTREAM_DIR" ]; then UPSTREAM_DIR="upstream"; fi
ROOT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
UPSTREAM_DIR="$(cd "$UPSTREAM_DIR" && pwd)"
OUT_DIR="$ROOT_DIR/build-output"

command -v xcodebuild >/dev/null || { echo "Xcode command line tools are required." >&2; exit 2; }
command -v ldid >/dev/null || { echo "ldid is required. Install it with Homebrew." >&2; exit 2; }
command -v xcbeautify >/dev/null || { echo "xcbeautify is required. Install it with Homebrew." >&2; exit 2; }

python3 "$ROOT_DIR/DakiniStore/scripts/brand_upstream.py" "$UPSTREAM_DIR"

cd "$UPSTREAM_DIR"
mkdir -p "$OUT_DIR" build/logs
set -o pipefail
NSUnbufferedIO=YES make -B build 2>&1 | tee build/logs/dakinistore-build.log | xcbeautify --renderer github-actions
make fakesign 2>&1 | tee -a build/logs/dakinistore-build.log
make ipa 2>&1 | tee -a build/logs/dakinistore-build.log

rm -rf "$OUT_DIR/package"
mkdir -p "$OUT_DIR/package"
cd "$OUT_DIR/package"
/usr/bin/ditto -x -k "$UPSTREAM_DIR/SideStore.ipa" .
APP="Payload/SideStore.app"
[ -d "$APP" ] || { echo "Build did not contain Payload/SideStore.app" >&2; exit 3; }

/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName DakiniStore' "$APP/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName DakiniStore' "$APP/Info.plist"
BUNDLE_ID=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")
[ "$BUNDLE_ID" = "net.cryptodakini.DakiniStore" ] || {
  echo "Unexpected app bundle ID: $BUNDLE_ID" >&2
  exit 4
}

/usr/bin/zip -qry "$OUT_DIR/DakiniStore.ipa" Payload
/usr/bin/unzip -t "$OUT_DIR/DakiniStore.ipa" >/dev/null

cat > "$OUT_DIR/BUILD-INFO.txt" <<EOF
DakiniStore iOS build
Product display name: DakiniStore
Bundle identifier: $BUNDLE_ID
Upstream project: https://github.com/SideStore/SideStore
Upstream commit: 0a83c781678775e7fb3732d9ce47ee7621890b2a
License: GNU Affero General Public License v3.0 (AGPL-3.0)
Upstream Anisette default: https://ani.sidestore.io
Select SideStore (New) in Settings before first Apple sign-in, as described in DAKINISTORE_SETUP.md.

This is an ad-hoc/fake-signed IPA artifact. It is not signed to your Apple ID.
Use DakiniLoader to sign it with your Apple ID before installation.
Pairing must also be completed before on-device refresh can work.
EOF
cp "$UPSTREAM_DIR/LICENSE" "$OUT_DIR/UPSTREAM-AGPL-3.0.txt"
cp "$UPSTREAM_DIR/README.md" "$OUT_DIR/UPSTREAM-README.md"

cd "$OUT_DIR"
/usr/bin/zip -qry DakiniStore-iOS-Build-Package.zip DakiniStore.ipa BUILD-INFO.txt UPSTREAM-AGPL-3.0.txt UPSTREAM-README.md
echo "DakiniStore IPA: $OUT_DIR/DakiniStore.ipa"
echo "Build package: $OUT_DIR/DakiniStore-iOS-Build-Package.zip"
