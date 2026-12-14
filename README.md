# Homebrew tap

```sh
brew install --cask SATYAM1000/tap/baton
```

[Baton](https://satyam1000.github.io/baton/) switches between Claude Code
accounts on macOS and keeps one shared history.

To publish a new version: upload `Baton.dmg` to a `v<version>` release of
[SATYAM1000/baton](https://github.com/SATYAM1000/baton), then update `version`
and `sha256` (`shasum -a 256 Baton.dmg`) in `Casks/baton.rb`.
