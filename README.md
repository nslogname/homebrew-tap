# nslogname/homebrew-tap

Official Homebrew Tap for [BarTidy](https://github.com/nslogname/BarTidy), [JDK Manager](https://github.com/nslogname/jdk-manager), and related macOS utilities.

## Available Casks

| Cask | App | Description | Install |
| :--- | :--- | :--- | :--- |
| `bartidy` | [BarTidy](https://github.com/nslogname/BarTidy) | Lightweight macOS menu bar manager with a self-healing Watchdog | `brew install --cask nslogname/tap/bartidy` |
| `jdk-manager` | [JDK Manager](https://github.com/nslogname/jdk-manager) | Lightweight desktop JDK version manager with a native Rust shim | `brew install --cask --no-quarantine nslogname/tap/jdk-manager` |

## Usage

### Install directly

```bash
brew install --cask nslogname/tap/bartidy
brew install --cask --no-quarantine nslogname/tap/jdk-manager
```

### Or tap first, then install

```bash
brew tap nslogname/tap
brew install --cask bartidy
brew install --cask --no-quarantine jdk-manager
```

### Upgrade / Uninstall

```bash
brew upgrade --cask bartidy
brew upgrade --cask jdk-manager

# Full uninstall including saved preferences
brew uninstall --cask --zap bartidy
brew uninstall --cask --zap jdk-manager
```

> **First launch note**: BarTidy is notarized by Apple and opens without extra steps. For other community builds that are ad-hoc signed, pass `--no-quarantine` on install or right-click the `.app` → **Open** on first launch.
