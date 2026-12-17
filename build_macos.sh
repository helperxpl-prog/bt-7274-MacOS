#!/usr/bin/env bash
set -euo pipefail

# Standalone macOS .app + .dmg builder for BT-7274.
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${ROOT_DIR}"

if [[ -x "${ROOT_DIR}/venv/bin/python" ]]; then
    PYTHON_BIN="${ROOT_DIR}/venv/bin/python"
elif command -v python3 >/dev/null 2>&1; then
    PYTHON_BIN="$(command -v python3)"
else
    echo "[ERROR] python3 not found."
    exit 1
fi

"${PYTHON_BIN}" -m PyInstaller --noconfirm --clean "${ROOT_DIR}/bt-7274-macos.spec"

APP_BUNDLE="${ROOT_DIR}/dist/BT-7274.app"
if [[ ! -d "${APP_BUNDLE}" ]]; then
    echo "[ERROR] Expected macOS app bundle at ${APP_BUNDLE}"
    exit 1
fi

for forbidden in "api_keys.json" "secrets.enc" ".keystore" "long_term.json"; do
    leaked="$(find "${APP_BUNDLE}" -name "${forbidden}" 2>/dev/null || true)"
    if [[ -n "${leaked}" ]]; then
        echo "[ERROR] Forbidden secret/user file leaked into bundle: ${leaked}"
        rm -rf "${APP_BUNDLE}"
        exit 1
    fi
done

echo "[Build] macOS bundle created at: ${APP_BUNDLE}"
if command -v hdiutil >/dev/null 2>&1; then
    hdiutil create -volname "BT-7274" -srcfolder "${APP_BUNDLE}" -ov -format UDZO "${ROOT_DIR}/dist/BT-7274-macOS.dmg"
    echo "[Build] DMG created at: ${ROOT_DIR}/dist/BT-7274-macOS.dmg"
fi
