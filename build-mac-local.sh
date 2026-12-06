#!/usr/bin/env bash
# Local ad-hoc macOS build of the bedrock fork (Apple Silicon).
# No Xcode, Developer ID, or notarization needed.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf dist .next/standalone
npm ci
npm run plugins:setup
npm run build
node scripts/build-server.mjs

CSC_IDENTITY_AUTO_DISCOVERY=false npx electron-builder --mac --arm64 --dir \
  -c.mac.icon=build/icon.icns \
  -c.mac.notarize=false \
  -c.mac.identity=null

codesign --force --deep --sign - dist/mac-arm64/LearnHarness.app
echo
echo "Built: $(pwd)/dist/mac-arm64/LearnHarness.app"
