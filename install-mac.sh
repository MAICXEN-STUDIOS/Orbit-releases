#!/usr/bin/env bash
set -euo pipefail

APP_NAME="Orbit"
DMG_URL="https://github.com/MAICXEN-STUDIOS/Orbit-releases/releases/latest/download/Orbit-arm64.dmg"
TMP_DIR="$(mktemp -d)"
DMG_PATH="$TMP_DIR/Orbit-arm64.dmg"
MOUNT_POINT="/Volumes/Orbit"

cleanup() {
  if [ -d "$MOUNT_POINT" ]; then
    hdiutil detach "$MOUNT_POINT" -quiet 2>/dev/null || true
  fi
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

echo ""
echo "  MAICXEN EDGE — Orbit Installer for macOS (Apple Silicon)"
echo "  ────────────────────────────────────────────────────────"
echo "  Downloading latest Orbit.dmg..."
curl -fL --progress-bar "$DMG_URL" -o "$DMG_PATH"

echo "  Mounting disk image..."
hdiutil attach "$DMG_PATH" -nobrowse -quiet -mountpoint "$MOUNT_POINT"

echo "  Installing Orbit.app to /Applications..."
rm -rf "/Applications/${APP_NAME}.app"
ditto "${MOUNT_POINT}/${APP_NAME}.app" "/Applications/${APP_NAME}.app"

echo "  Clearing macOS quarantine attributes..."
xattr -cr "/Applications/${APP_NAME}.app" || true

echo "  Launching Orbit..."
open "/Applications/${APP_NAME}.app"

echo ""
echo "  ✓ Orbit installed successfully in /Applications/Orbit.app"
echo ""
