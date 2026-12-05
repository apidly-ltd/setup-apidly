#!/usr/bin/env bash
# Installs the Apidly CLI from apidly.com/downloads after verifying its SHA-256.
# Inputs come from environment variables (never interpolated into the script):
#   INPUT_VERSION  "latest" or an exact version such as 0.1.58
#   APIDLY_DOWNLOAD_BASE  override for testing (default https://apidly.com/downloads)
set -euo pipefail

BASE="${APIDLY_DOWNLOAD_BASE:-https://apidly.com/downloads}"
VERSION="${INPUT_VERSION:-latest}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fetch() { curl --fail --silent --show-error --location --retry 3 --proto '=https,file' -o "$2" "$1"; }

if [ "$VERSION" = "latest" ]; then
  fetch "$BASE/latest.json" "$WORK/latest.json"
  VERSION="$(node -e 'const j=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"));const f=(j.files||[]).find(x=>x.kind==="cli");process.stdout.write(String((f&&f.version)||j.version||""))' "$WORK/latest.json")"
fi

if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([-.][0-9A-Za-z.]+)?$ ]]; then
  echo "::error::Invalid Apidly CLI version: '$VERSION'"; exit 1
fi

FILE="apidly-cli-$VERSION.tgz"
fetch "$BASE/$FILE" "$WORK/$FILE"
fetch "$BASE/SHA256SUMS" "$WORK/SHA256SUMS"

EXPECTED="$(awk -v f="$FILE" '$2==f || $2=="*"f {print $1; exit}' "$WORK/SHA256SUMS")"
if [ -z "$EXPECTED" ]; then
  echo "::error::$FILE is not listed in SHA256SUMS"; exit 1
fi
ACTUAL="$(node -e 'const c=require("crypto"),fs=require("fs");process.stdout.write(c.createHash("sha256").update(fs.readFileSync(process.argv[1])).digest("hex"))' "$WORK/$FILE")"
if [ "$EXPECTED" != "$ACTUAL" ]; then
  echo "::error::SHA-256 mismatch for $FILE (expected $EXPECTED, got $ACTUAL)"; exit 1
fi
echo "SHA-256 verified for $FILE"

npm install --global --no-audit --no-fund "$WORK/$FILE"

INSTALLED="$(apidly --version | tr -d '\r' | head -n1)"
echo "Installed Apidly CLI: $INSTALLED"
if [ -n "${GITHUB_OUTPUT:-}" ]; then echo "version=$VERSION" >> "$GITHUB_OUTPUT"; fi
