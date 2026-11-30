# Superbird Homebrew tap

Install [Superbird](https://github.com/CainCosta/Superbird) on an Apple Silicon Mac:

```sh
brew install --cask caincosta/superbird/superbird
```

Upgrade with `brew upgrade --cask superbird`, and remove it (with its profiles and settings) with `brew uninstall --zap --cask superbird`.

## Gatekeeper

Superbird builds are ad-hoc signed. They aren't signed with an Apple Developer ID or notarized, so macOS would refuse to open a downloaded copy. The cask removes the `com.apple.quarantine` flag from `Superbird.app` after every install and upgrade, which is what lets it open. Installing from this tap is how you opt in to that. If you'd rather not, download the zip from the [releases page](https://github.com/CainCosta/Superbird/releases) and approve it yourself under System Settings > Privacy & Security.

## Updates

`.github/workflows/bump.yml` checks Superbird's releases every hour (and right away when Superbird's release job pings it) and commits the new version and checksum to `Casks/superbird.rb`. Prereleases count, since Superbird currently ships alpha builds.
