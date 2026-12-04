#!/usr/bin/env bash
# Point Casks/specwithcode.rb at the latest stable SpecWithCode release.
# The checksum comes from the release's own SHA256SUMS file and is checked against the disk
# image at the exact URL the cask will download, before the cask is written.
set -euo pipefail

repo="anton-abyzov/specwithcode"
cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/specwithcode.rb"
base="https://github.com/${repo}/releases/download"

if [ -n "${SPECWITHCODE_VERSION:-}" ]; then
  tag="v${SPECWITHCODE_VERSION#v}"
else
  tag="$(gh api "repos/${repo}/releases/latest" --jq .tag_name)"
fi
# Stable tags are exactly vMAJOR.MINOR.PATCH; the cask URL adds the "v" itself.
if ! printf '%s' "$tag" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'; then
  echo "Not a stable release tag: ${tag}" >&2
  exit 1
fi
version="${tag#v}"

asset="SpecWithCode-${version}-arm64.dmg"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
curl -fsSL --proto =https --proto-redir =https -o "$work/SHA256SUMS" "${base}/${tag}/SHA256SUMS"
rows="$(awk -v f="$asset" '$2 == f || $2 == "*" f { print $1 }' "$work/SHA256SUMS")"
if [ "$(printf '%s\n' "$rows" | grep -c .)" != 1 ] || ! printf '%s' "$rows" | grep -Eq '^[0-9a-f]{64}$'; then
  echo "Expected exactly one SHA-256 for ${asset} in ${tag} SHA256SUMS" >&2
  exit 1
fi
sha="$rows"

# The same URL the cask builds from `version`.
url="${base}/v${version}/${asset}"
curl -fsSL --proto =https --proto-redir =https -o "$work/$asset" "$url"
if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$work/$asset" | awk '{print $1}')"
else
  actual="$(shasum -a 256 "$work/$asset" | awk '{print $1}')"
fi
if [ "$actual" != "$sha" ]; then
  echo "${url} has SHA-256 ${actual}, but SHA256SUMS lists ${sha}" >&2
  exit 1
fi

sed -i.bak -E \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha}\"/" \
  "$cask"
rm -f "${cask}.bak"
grep -q "^  version \"${version}\"$" "$cask" && grep -q "^  sha256 \"${sha}\"$" "$cask" || {
  echo "The cask was not updated as expected" >&2
  exit 1
}
echo "specwithcode ${version} ${sha}"
