# Toolcrab Homebrew tap

Install [Toolcrab](https://github.com/toolcrab/toolcrab) on macOS (Apple silicon, macOS 14.4 or later):

```sh
brew install --cask toolcrab/tap/toolcrab
```

Toolcrab updates itself (Settings → About). `brew upgrade` leaves it alone unless you pass `--greedy`.

Remove the app: `brew uninstall --cask toolcrab`. Add `--zap` to remove its settings and data too.

The cask follows the latest published release. A workflow in this repository checks once an hour.
