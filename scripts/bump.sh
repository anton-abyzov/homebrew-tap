#!/usr/bin/env bash
# Point Casks/specwithcode.rb at the latest stable SpecWithCode release.
# The checksum comes from the release's own SHA256SUMS file.
set -euo pipefail

repo="anton-abyzov/specwithcode"
cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/specwithcode.rb"
base="${SPECWITHCODE_RELEASE_BASE_URL:-https://github.com/${repo}/releases/download}"

if [ -n "${SPECWITHCODE_VERSION:-}" ]; then
  tag="v${SPECWITHCODE_VERSION#v}"
else
  tag="$(gh api "repos/${repo}/releases/latest" --jq .tag_name)"
fi
version="${tag#v}"
case "$version" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "Unexpected release tag: ${tag}" >&2; exit 1 ;;
esac
case "$version" in
  *[!0-9.]*) echo "Not a stable version: ${version}" >&2; exit 1 ;;
esac

asset="SpecWithCode-${version}-arm64.dmg"
sums="$(curl -fsSL "${base}/${tag}/SHA256SUMS")"
sha="$(printf '%s\n' "$sums" | awk -v f="$asset" '$2 == f { print $1 }')"
if ! printf '%s' "$sha" | grep -Eq '^[0-9a-f]{64}$'; then
  echo "No SHA-256 for ${asset} in ${tag} SHA256SUMS" >&2
  exit 1
fi

sed -i.bak -E \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha}\"/" \
  "$cask"
rm -f "${cask}.bak"
echo "specwithcode ${version} ${sha}"
