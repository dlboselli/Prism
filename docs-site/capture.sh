#!/bin/sh
# Take pictures of the glass components from the running example app.
#
# The snapshot tests cannot draw Liquid Glass, so the docs previews for the
# components listed below come from the simulator instead. Run from the repo
# root with a booted simulator's id, then run docs-site/make_previews.py:
#
#     docs-site/capture.sh <simulator id>
#
# Pictures land in docs-site/captures as PDS<Name>.light.png and .dark.png.
set -e
UDID="$1"
[ -n "$UDID" ] || { echo "usage: docs-site/capture.sh <simulator id>"; exit 1; }
NAMES="Composer MapCallout NavigationBar SubNavigationBar Toast Toggle"
BUILD="${TMPDIR:-/tmp}/prism-capture-build"
OUT="$(pwd)/docs-site/captures"  # simctl needs a full path
mkdir -p "$OUT"

xcodebuild build -project Example/PrismExample.xcodeproj -scheme PrismExample \
  -destination "platform=iOS Simulator,id=$UDID" -derivedDataPath "$BUILD" > "$BUILD.log" 2>&1 \
  || { tail -20 "$BUILD.log"; exit 1; }
xcrun simctl install "$UDID" "$BUILD/Build/Products/Debug-iphonesimulator/PrismExample.app"

for mode in light dark; do
  xcrun simctl ui "$UDID" appearance "$mode"
  for name in $NAMES; do
    xcrun simctl launch --terminate-running-process "$UDID" Poly.Prism -PrismCapture "$name" > /dev/null
    # Long enough to launch and settle, short enough to catch the toast before it leaves.
    sleep 1.6
    xcrun simctl io "$UDID" screenshot "$OUT/PDS$name.$mode.png" > /dev/null 2>&1
    echo "captured $name ($mode)"
  done
done
xcrun simctl ui "$UDID" appearance light
xcrun simctl terminate "$UDID" Poly.Prism 2>/dev/null || true
