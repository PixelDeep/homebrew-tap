# Homebrew tap for Cats on Keyboards

Command-line tools from Cats on Keyboards. For now: `catalog`, the terminal app for
[Catalog](https://catalog.catsonkeyboards.se), a project tool.

```
brew tap pixeldeep/tap
brew trust pixeldeep/tap
brew install pixeldeep/tap/catalog
```

(Homebrew 7 loads formulas from a tap like this one only once you've trusted it.)

Upgrading:

```
brew update && brew upgrade catalog
```

(`brew update` first: Homebrew refreshes a tap like this one by itself only once a day.)

The formula is written by Catalog's release workflow; the program is downloaded from
catalog.catsonkeyboards.se. It needs an account on that server: `catalog login` signs in.
