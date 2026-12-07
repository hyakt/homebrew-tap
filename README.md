# hyakt/homebrew-tap

Personal Homebrew tap for distributing CLI tools and macOS apps.

## Publish flow
1. Add or update formulae under `Formula/` or casks under `Casks/`.
2. Commit and push to `main`.
3. For binary releases, upload archives to GitHub Releases and point the formula/cask `url`/`sha256` to them.

## Install
```bash
brew tap hyakt/tap
brew trust hyakt/tap
brew install <formula-name>
brew install --cask <cask-name>
```

Casks backed by private GitHub releases (`spotrec`, `yaku`) authenticate via `HOMEBREW_GITHUB_API_TOKEN` or an active `gh auth login` session.

## Update a formula or cask
- Bump `version` / `url` to the new release asset.
- Update `sha256` using `shasum -a 256 <file>`.
- Commit and push; users can `brew upgrade <name>`.
