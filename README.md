# Homebrew tap

```sh
brew tap killianhzr/tap
brew trust --cask killianhzr/tap/tokedex          # or killianhzr/tap/hero-token-bar
brew install --cask killianhzr/tap/tokedex        # or killianhzr/tap/hero-token-bar
```

Homebrew 7 installs a cask from outside its own repositories only once you trust it: that is the second line.

- [Tokedex](https://github.com/KillianHzr/Tokedex): a token tracker for the macOS menu bar that hatches Pokémon from your usage.
- [HeroTokenBar](https://github.com/KillianHzr/HeroTokenBar): a token tracker for the macOS menu bar, with an RPG living in it.

Each cask always takes the latest release, and the app updates itself afterwards.
