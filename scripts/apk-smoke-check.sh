#!/usr/bin/env bash
set -euo pipefail

# Minimal CLI smoke-check example:
# 1. Verifies phones-cloud-cli is installed
# 2. Captures a pre-install screenshot
# 3. Installs a test APK URL onto the target real Android device
# 4. Captures a post-install screenshot for CI/QA evidence
#
# Usage:
#   export PHONES_CLOUD_DEVICE_ID="dev_xxxxxxxxxxxxxxxx"
#   ./scripts/apk-smoke-check.sh "https://example.com/builds/app-debug.apk"

APK_URL="${1:-}"
DEVICE_ID="${PHONES_CLOUD_DEVICE_ID:-}"
OUT_DIR="${OUT_DIR:-./artifacts/smoke-$(date +%Y%m%d-%H%M%S)}"

if [ -z "$APK_URL" ]; then
  echo "Usage: PHONES_CLOUD_DEVICE_ID=<device_id> $0 <apk_url>" >&2
  exit 1
fi

if ! command -v phones-cloud-cli >/dev/null 2>&1; then
  echo "error: phones-cloud-cli not found in PATH. Download from https://www.phones-cloud.com/developer-cli" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

DEVICE_ARGS=()
if [ -n "$DEVICE_ID" ]; then
  DEVICE_ARGS=(--device "$DEVICE_ID")
fi

echo "[1/3] Capturing baseline screenshot -> ${OUT_DIR}/01-before.png"
phones-cloud-cli adb screenshot "${DEVICE_ARGS[@]}" --out "${OUT_DIR}/01-before.png" --quality 80

echo "[2/3] Installing test APK: ${APK_URL}"
phones-cloud-cli adb install "${DEVICE_ARGS[@]}" --url "$APK_URL" --timeout 180

echo "[3/3] Capturing post-install screenshot -> ${OUT_DIR}/02-after.png"
phones-cloud-cli adb screenshot "${DEVICE_ARGS[@]}" --out "${OUT_DIR}/02-after.png" --quality 80

echo "Done. Artifacts saved to ${OUT_DIR}"
