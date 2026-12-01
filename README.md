# Homebrew tap for Geared

```sh
brew install geared-team/tap/geared-cli
```

This tap holds one formula, `Formula/geared-cli.rb`. It installs `geared`, the client that sends Claude Code and Codex hook events to a [Geared](https://geared.team) server. It works on macOS and Linux, on Apple silicon, Intel and ARM.

After the install, run `geared install --server <your Geared URL> --token <token>` and restart Claude Code. Run `brew upgrade geared-cli` to get a new version.

The release workflow of [geared-team/geared-cli](https://github.com/geared-team/geared-cli) writes the formula. Do not change it by hand.
