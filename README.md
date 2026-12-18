# Homebrew tap for Thaw

[Thaw](https://github.com/jeffreykentjr/thaw) is a cooperative expedition game
on a thawing world, and a benchmark for teams of AI agents. This tap installs
the desktop game on macOS 11 or later, on Apple silicon or Intel:

```sh
brew install --cask jeffreykentjr/thaw/thaw
```

Upgrade with `brew upgrade --cask thaw`. `brew uninstall --zap --cask thaw`
also removes the saves in `~/Library/Application Support/thaw`.

The game is ad hoc signed and not notarized. The cask clears the quarantine
flag after install, so it opens without the Gatekeeper prompt.

`Casks/thaw.rb` is written by the release job in the Thaw repository
(`tools/release/update_cask.py`) when a `viewer-X.Y.Z` tag is published. Until
the first release, the cask's hashes are placeholders and install fails.
Linux builds and install notes are on the
[releases page](https://github.com/jeffreykentjr/thaw/releases) and in
[docs/release/desktop.md](https://github.com/jeffreykentjr/thaw/blob/main/docs/release/desktop.md).
