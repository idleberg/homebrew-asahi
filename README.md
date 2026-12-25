# :beer: homebrew-asahi

> Unified tap to distribute my own apps and some third-parties not available on Homebrew.

[![License](https://img.shields.io/github/license/idleberg/homebrew-asahi?color=blue&style=for-the-badge)](LICENSE)
[![Build](https://img.shields.io/github/actions/workflow/status/idleberg/homebrew-asahi/ci.yml?style=for-the-badge)](https://github.com/idleberg/homebrew-asahi/actions)

## Usage

Any included software can be installed directly using either of these commands:

```sh
# Formulae
$ brew install idleberg/asahi/<formula>

# Casks
$ brew install --cask idleberg/asahi/<cask>
```

Alternatively, you can "tap" into the repository, basically adding it as installation source, and discard the prefixes when installing:

```sh
$ brew tap idleberg/asahi
```
### Formulae

```sh
$ brew install <formula>
```

### Casks

```sh
$ brew install --cask <cask>
```

## Software

> [!NOTE]  
> If you're missing a previously available software, it's probably listed in [DEPRECATED.md](DEPRECATED.md).

### Casks

- [Band M8](https://github.com/idleberg/band-m8): Desktop back office for Bandcamp sellers
- [Cleansi](https://github.com/idleberg/cleansi): Removes sharing IDs and other tracking parameters from URLs
- [Dent Desktop](https://github.com/idleberg/dent-desktop): Desktop application for dent, the opinionated NSIS code formatter
- [Diznfo](https://github.com/idleberg/quicklook-nfo): Modern, configurable viewer and Quicklook plugin for NFO/DIZ files
- [io](https://github.com/idleberg/io): Menu bar utility that routes audio
- [Last M8](https://github.com/idleberg/last-m8): Menu bar app that scrobbles Apple Music and Spotify to Last.fm
- [Quick Look Dev](https://github.com/idleberg/quicklook-nsis): Quick Look plugin for developers
- [Rinse M8](https://github.com/idleberg/rinse-m8): Browse, download and listen to on-demand episodes from rinse.fm

### Formulae

- [`ardent`](https://github.com/idleberg/ardent): Opinionated formatter for NSIS scripts
- [`clark`](https://github.com/idleberg/clark): CLI for clark, the Rust port of Bombshell's clack prompts
- [`dropboxignore`](https://github.com/sp1thas/dropboxignore): Command-line tool for ignoring files in Dropbox
- [`hashman`](https://github.com/idleberg/go-hashman): Command-line tool to calculate multiple checksums at once
- [`krampus`](https://github.com/idleberg/krampus): Command-line tool to kill one or more processes by their port number
- [`nsis-lsp`](https://github.com/idleberg/nsis-lsp): Opinionated language server for NSIS
- [`pklenv`](https://github.com/idleberg/pklenv): Typed, cascading environment config
- [`wgv`](https://github.com/idleberg/wgv): Cross-platform WinGet manifest validator

## License

This work is licensed under [The MIT License](LICENSE).
