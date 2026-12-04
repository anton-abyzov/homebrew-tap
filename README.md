# Homebrew tap for SpecWithCode

```sh
brew install --cask anton-abyzov/tap/specwithcode
```

Installs [SpecWithCode](https://specwithcode.com/), a desktop workbench for coding agents, on an Apple silicon Mac running macOS 13 or later.

The cask downloads the signed and notarized DMG from the [latest stable release](https://github.com/anton-abyzov/specwithcode/releases/latest) and checks it against the SHA-256 published with that release. The app updates itself after that, so `brew upgrade` leaves it alone unless you pass `--greedy`.

Uninstall:

```sh
brew uninstall --cask specwithcode
```

Without Homebrew: `curl -fsSL https://specwithcode.com/install.sh | bash`, or the DMG from the release page.

## How the cask stays current

`.github/workflows/bump.yml` runs every hour, reads the latest stable release and its `SHA256SUMS`, and commits the new version and checksum. To run it by hand: `bash scripts/bump.sh`.

Problems with the app go to [anton-abyzov/specwithcode issues](https://github.com/anton-abyzov/specwithcode/issues).
