# homebrew-tap

Official Homebrew Tap for [BarTidy](https://github.com/3499623985/BarTidy) and related macOS utilities.

## Usage

Install **BarTidy** with a single command:

```bash
brew install --cask 3499623985/tap/bartidy
```

Or add the tap first:

```bash
brew tap 3499623985/tap
brew install --cask bartidy
```

### Upgrade / Uninstall

```bash
brew upgrade --cask bartidy
brew uninstall --cask bartidy
```

> **First launch note**: Since community builds are ad-hoc signed, you can pass `--no-quarantine` (`brew install --cask --no-quarantine 3499623985/tap/bartidy`) or right-click **BarTidy.app → Open** on first launch.
