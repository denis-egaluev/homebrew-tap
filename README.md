# Diffside Homebrew tap

This third-party cask compiles [Diffside](https://github.com/denis-egaluev/diffside) and its MCP server from source on your Mac. Homebrew verifies the archive’s SHA-256, builds locally with Swift and installs the app in Applications. You need macOS 15 or later, Homebrew 7 and current Apple Command Line Tools with Swift 6. Run `xcode-select --install` if needed.

## Install

```sh
brew install --cask denis-egaluev/tap/diffside
```

Open **Diffside** in Applications. From Terminal, `diffside` opens the app and `diffside .` opens the current repository. Homebrew respects `--appdir` if you prefer a different folder.

To switch from the earlier formula or a manual install, disconnect your clients in the old copy before you quit it. See the [migration instructions](https://github.com/denis-egaluev/diffside/blob/main/docs/releases.md#migration) before installing the cask. Reconnect in **Settings → Integrations** once.

If another executable has the same name, run `type -a diffside` to inspect the search order. Use `"$(brew --prefix)/bin/diffside" .` to select this launcher.

## Update

Quit Diffside and run both commands. Each version builds locally. Restart connected AI clients after upgrading.

```sh
brew update
brew upgrade --cask denis-egaluev/tap/diffside
```

## Uninstall

Disconnect clients in **Settings → Integrations** and quit Diffside. Run `brew uninstall --cask denis-egaluev/tap/diffside`. Your review history and preferences remain on your Mac.

## License and maintenance

This tap and the Diffside code use the [MIT license](LICENSE). The Diffside name, logo and app icon are covered by the [project’s branding policy](https://github.com/denis-egaluev/diffside/blob/main/BRANDING.md).

See the [release guide](https://github.com/denis-egaluev/diffside/blob/main/docs/releases.md) to generate `Casks/diffside.rb` from a source release. Report issues in the [Diffside repository](https://github.com/denis-egaluev/diffside/issues).
