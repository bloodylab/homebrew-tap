# BloodyLab Homebrew tap

Install [Eargasm](https://github.com/bloodylab/eargasm) on macOS 15 or newer with Apple Silicon, or on Linux with x86-64 or ARM64.

```sh
brew install bloodylab/tap/eargasm
```

Homebrew may ask you to trust the [Eargasm cask](Casks/eargasm.rb) the first time. It checks the archive against the pinned SHA-256 digest and installs FFmpeg and yt-dlp as dependencies.

On macOS, open **Eargasm** in Applications. The app is ad hoc signed and unnotarized. Gatekeeper may block the first launch. On Linux, run `eargasm` from a graphical session with X11 or XWayland.

## Upgrade or remove

```sh
brew update
brew upgrade --cask bloodylab/tap/eargasm
```

```sh
brew uninstall --cask bloodylab/tap/eargasm
```

## Publish a cask update

After a stable [Eargasm release](https://github.com/bloodylab/eargasm/releases/latest), run `scripts/update-eargasm` from this checkout with Python 3 and the GitHub CLI. It checks the three archive digests against the published checksums before updating the cask. Review the diff, run `brew style Casks/eargasm.rb`, and commit and push the verified changes.
