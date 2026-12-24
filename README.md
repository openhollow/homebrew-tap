# Homebrew tap for Glyphio

Installs [Glyphio](https://github.com/openhollow/glyphio) on macOS 14 or later:

```sh
brew install --cask openhollow/tap/glyphio
```

Glyphio isn't notarized by Apple, so macOS stops the first launch. Open it once, then choose
**Open Anyway** in System Settings → Privacy & Security.

Glyphio updates itself. `brew uninstall --cask glyphio` keeps your snippets and captures;
add `--zap` to remove them too.

## How it stays current

`.github/workflows/update.yml` looks for a new Glyphio release every day, points the cask at it,
installs and removes it on a Mac, and commits the change only if that worked. To do it straight
after a release, run **Update** from the Actions tab. GitHub pauses the daily run after 60 days
without a commit here; the Actions tab has a button to turn it back on.
