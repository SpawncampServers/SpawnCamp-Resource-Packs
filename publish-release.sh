#!/usr/bin/env bash
set -euo pipefail

TAG="resource-packs-2026-07"
TITLE="John Smith Legacy Java 26.2 v4 + Bedrock 26.30"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAVA_PACK="$ROOT_DIR/release-assets/John Smith Legacy 26.2 v4.zip"
BEDROCK_PACK="$ROOT_DIR/release-assets/John Smith Legacy Bedrock 26.30.mcpack"

command -v gh >/dev/null 2>&1 || {
  echo "GitHub CLI (gh) is not installed. Install it, then run: gh auth login" >&2
  exit 1
}

gh auth status

[[ -f "$JAVA_PACK" && -f "$BEDROCK_PACK" ]] || {
  echo "One or both files are missing from release-assets/." >&2
  exit 1
}

gh release create "$TAG" \
  "$JAVA_PACK" \
  "$BEDROCK_PACK" \
  --title "$TITLE" \
  --notes $'Unmodified John Smith Legacy resource packs for SpawnCampServers multiplayer use.\n\nCredit: JimStoneCraft and JohnSmith\nOfficial source: https://www.johnsmithlegacy.co.uk/\n\nJava: John Smith Legacy 26.2 v4\nBedrock: John Smith Legacy Bedrock 26.30'

echo "Release created successfully."
