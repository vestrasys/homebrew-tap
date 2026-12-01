# Vestra Player Homebrew tap

The Homebrew cask for [Vestra Player](https://vestraplayer.com/), a media player
built on mpv and extended with plugins. The cask installs the signed and
notarized release from
[vestrasys/vestra-player](https://github.com/vestrasys/vestra-player/releases).

Requirements: a Mac with Apple silicon and macOS 15 Sequoia or later.

## Install

```sh
brew install --cask vestrasys/tap/vestra-player
```

This taps `vestrasys/tap` and installs `Vestra Player.app` into `/Applications`.

## Upgrade

```sh
brew update
brew upgrade --cask vestra-player
```

The cask is updated automatically shortly after each new release.

## Uninstall

```sh
brew uninstall --cask vestra-player
```

This removes the app and keeps your settings, plugins and playlists. To remove
those as well (`~/Library/Application Support/Vestra`, `~/Library/Caches/Vestra`
and the app's preferences):

```sh
brew uninstall --zap --cask vestra-player
```

To remove the tap itself:

```sh
brew untap vestrasys/tap
```

## Problems

Problems with the player go to
[vestrasys/vestra-player issues](https://github.com/vestrasys/vestra-player/issues);
problems with the cask itself to this repository's issues.
