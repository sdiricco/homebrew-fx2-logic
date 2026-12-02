# Homebrew tap for Probescope

```bash
brew trust sdiricco/probescope     # once, Homebrew requires it for third-party taps
brew install --cask sdiricco/probescope/probescope
```

Installs the app and `sigrok-cli`. Upgrade with `brew upgrade --cask probescope`.
The app is signed with a Developer ID and notarized by Apple.

Probescope was called FX2 Logic until 0.1.0: `cask_renames.json` moves existing
installs to the new name.

Probescope: https://sdiricco.github.io/probescope/ · https://github.com/sdiricco/probescope
