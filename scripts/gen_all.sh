#!/usr/bin/env bash
set -euo pipefail

echo "Generating Serverpod models & client..."
cd shopsaathi_server
serverpod generate
cd ..

echo "Generating Flutter localizations (EN, TE, HI)..."
cd shopsaathi_flutter
flutter gen-l10n
cd ..

echo "Done."
