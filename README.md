# Debsnil24's Homebrew tap

## Stash

Clipboard history for macOS that stays on your Mac. [Project page](https://github.com/Debsnil24/Stash).

```bash
brew tap debsnil24/tap
brew trust debsnil24/tap      # Homebrew 7+ only loads casks from taps you trust
brew install --cask stash-clipboard
```

Upgrade with `brew upgrade --cask stash-clipboard`.

`brew uninstall --cask stash-clipboard` removes the app and keeps your history.
`brew uninstall --zap --cask stash-clipboard` also deletes your clipboard history and
settings.

The cask is named `stash-clipboard` because Homebrew already has an unrelated `stash` cask.
