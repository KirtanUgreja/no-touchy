#!/bin/sh
# Compiles AppIcon.icon into icon/built. Needs Xcode 26 or later, and only after changing the icon.
set -eu
cd "$(dirname "$0")"
mkdir -p built
xcrun actool AppIcon.icon --compile built --app-icon AppIcon --platform macosx \
  --minimum-deployment-target 15.0 --output-partial-info-plist /dev/null --errors --warnings
