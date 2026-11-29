#!/usr/bin/env bash
set -euo pipefail

version="${1:?usage: check-release-version.sh <version>}"

cd "$(git rev-parse --show-toplevel)"

manifest=".claude-plugin/marketplace.json"
actual=$(jq -r '.metadata.version' "$manifest")

if [ "$actual" != "$version" ]; then
  echo "::error::$manifest has metadata.version $actual but $version is being released. Bump it first (see CONTRIBUTING.md)."
  exit 1
fi

echo "Marketplace version matches the release: $version"
