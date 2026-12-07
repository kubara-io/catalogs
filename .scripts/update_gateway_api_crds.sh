#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <newVersion>"
  exit 1
fi

RAW_VERSION=$1
if [[ "$RAW_VERSION" =~ ^v ]]; then
  TAG="$RAW_VERSION"
  SEMVER="${RAW_VERSION#v}"
else
  TAG="v$RAW_VERSION"
  SEMVER="$RAW_VERSION"
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

CHART_DIR="$ROOT_DIR/bootstrap/platform-components/helm/gateway-api-crds"
CHART_FILE="$CHART_DIR/Chart.yaml"
TEMPLATE_FILE="$CHART_DIR/templates/gateway-api-standard.yaml"
CHANGELOG="$CHART_DIR/CHANGELOG.md"

if [ ! -f "$CHART_FILE" ]; then
  echo "Error: Chart file '$CHART_FILE' not found."
  exit 1
fi

echo "Fetching Gateway API standard CRDs for tag $TAG..."
mkdir -p "$CHART_DIR/templates"
curl -sSL -f "https://github.com/kubernetes-sigs/gateway-api/releases/download/${TAG}/standard-install.yaml" -o "$TEMPLATE_FILE"

sed -i "s/^version: .*/version: ${SEMVER}/" "$CHART_FILE"
sed -i "s/^appVersion: .*/appVersion: ${TAG}/" "$CHART_FILE"

TODAY=$(date +%F)

if [ ! -f "$CHANGELOG" ]; then
  cat > "$CHANGELOG" <<'EOF'
# Changelog
All notable changes to this chart will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this chart adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

EOF
fi

awk -v ver="$SEMVER" -v date="$TODAY" -v tag="$TAG" '
  BEGIN {
    new_entry = "## [" ver "] - " date "\n### Changed\n- Updated Gateway API standard CRDs to " tag "\n"
    inserted = 0
  }
  /^## \[/ && inserted==0 { print new_entry; inserted=1 }
  { print }
  END {
    if (inserted==0) {
      print new_entry
    }
  }
' "$CHANGELOG" > "$CHANGELOG".new && mv "$CHANGELOG".new "$CHANGELOG"

echo "Successfully updated Gateway API CRDs to $TAG."
