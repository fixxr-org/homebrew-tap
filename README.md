# FIXXR Homebrew Tap

Install [FIXXR](https://fixxr.org) — macOS endpoint lifecycle intelligence — via Homebrew.

```sh
brew install --cask fixxr-org/tap/fixxr
```

Upgrade:

```sh
brew upgrade --cask fixxr
```

Uninstall (with all local data):

```sh
brew uninstall --zap --cask fixxr
```

## What this is

This tap holds only the install recipe (`Casks/fixxr.rb`). It points at the
signed, notarized DMG served from `https://fixxr.org` — no product source lives
here. The cask is bumped automatically by the FIXXR release pipeline on each
release.

macOS 13 Ventura or later · Apple Silicon & Intel · signed & notarized by Apple.
