#!/usr/bin/env bash
# Builds the release APK and installs it on the phone (or the given device id).
set -euo pipefail
cd "$(dirname "$0")"

flutter build apk
flutter install -d "${1:-23191JEGR03752}"
