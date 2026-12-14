# Unified.to Homebrew tap

```sh
brew install unified-to/cli/unified
```

This taps `unified-to/cli` and installs the `unified` CLI in one step. Works on macOS and Linux (x86-64 and
ARM64), from the prebuilt binaries on the CLI's [releases](https://github.com/unified-to/unified-cli/releases).

Prefer the full name. Current Homebrew refuses to load formulae from an untrusted third-party tap, so
`brew tap unified-to/cli` followed by a plain `brew install unified` stops with an error until you run
`brew trust unified-to/cli`.

Docs: https://docs.unified.to/cli
