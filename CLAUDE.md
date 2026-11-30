# nolvane/homebrew-tap

Homebrew tap with casks for apps by nolvane. `brew install --cask nolvane/tap/<cask>` finds them.

## Layout
- `Casks/<name>.rb`: one cask per app.
- `scripts/check.sh`: Local CI (Ruby syntax and `brew style` for every cask, secret scan).

## Rules
- A cask is never written by hand. It comes from the app's release: `Casks/murmeli.rb` is
  `dist/murmeli.rb` from `scripts/make-release.sh` in `nolvane/murmeli`, after that version's GitHub
  release is published with exactly the tested disk image. Its `sha256` must match that release asset.
- Every change goes through a pull request; `main` is protected.
- Code, comments, commits and docs in English.
