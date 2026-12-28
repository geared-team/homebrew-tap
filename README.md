# Homebrew tap for Geared

```sh
brew install geared-team/tap/geared-cli
```

This tap holds one formula, `Formula/geared-cli.rb`. It installs `geared`, the client that sends Claude Code and Codex hook events to a [Geared](https://geared.team) server. It works on macOS and Linux, on Apple silicon, Intel and ARM.

After the install, run `geared install --server <your Geared URL> --token <token>` and restart Claude Code. Run `brew upgrade geared-cli` to get a new version.

The tap checks for a new CLI release every 30 minutes. It verifies the signed checksums and all four archives before it updates the formula.
