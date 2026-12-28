# Homebrew tap

Homebrew packages maintained by Leslie Russell.

## Install dunk

```sh
brew install lesliesrussell/tap/dunk
dunk
```

[dunk](https://github.com/lesliesrussell/dunk) is a Mason-inspired terminal UI for Homebrew.

```sh
brew update
brew upgrade lesliesrussell/tap/dunk
brew uninstall dunk
```

## Install born

```sh
brew install lesliesrussell/tap/born
born
```

[born](https://github.com/lesliesrussell/born) is a bash-compatible shell written in Blood. The formula installs the prebuilt binary from the release, for Apple silicon and macOS 15 or later.

## Install chez-wasm

```sh
brew install lesliesrussell/tap/chez-wasm
chez-wasm -e '(+ 1 2)'
chez-wasm demo
```

[chez-wasm](https://github.com/lesliesrussell/chez-wasm) runs the stock Chez Scheme 10.4.1 portable-bytecode boot files natively and in WebAssembly. The formula installs the prebuilt Apple silicon release archive, which includes the stock boot files and Chez Scheme's license and notice. After a release, dispatch `verify-chez-wasm-install.yml` or let the push to `main` run it.

## Install Moody

```sh
brew install lesliesrussell/tap/moody
moody
```

[Moody](https://lesliesrussell.github.io/moody/) is a native design board for Apple Silicon Macs. The formula builds the app locally and requires the Xcode Command Line Tools. Run `moody-mcp install-skill` to install its agent skill. Website capture uses Google Chrome.

## Maintenance

Submit formula changes through pull requests. The Homebrew test-bot workflow audits the tap, builds and tests changed formulae on macOS and Linux, and uploads bottles as workflow artifacts. After reviewing a green PR, run the `brew pr-pull` workflow with its PR number and exact reviewed head SHA to merge and publish bottles. This explicitly dispatched workflow has write permissions; routine validation has read-only permissions.

After publishing, dispatch `verify-install.yml` to install the public bottles and test the linked executable on clean macOS and Linux runners. This workflow does not publish or alter the tap.

Source archives and their SHA-256 checksums come from immutable [dunk releases](https://github.com/lesliesrussell/dunk/releases). Do not replace published release assets. Platforms without a matching bottle build from source using the formula's Rust build dependency.
