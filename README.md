# homebrew-tap

[Ramo](https://ramogit.app/), a native Git client for macOS, as a Homebrew cask.

```bash
brew install --cask dbeleza/tap/ramo
```

Ramo updates itself (Sparkle), so `brew upgrade` leaves it alone (`auto_updates true`); `brew upgrade --greedy` still works. The cask points to the signed and notarized DMG on `downloads.ramogit.app`; `Scripts/publish-release.sh` in the Ramo repository updates `version` and `sha256` here after every release.
