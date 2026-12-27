# Homebrew Tap

[Homebrew](https://brew.sh) tap for software by [@aethiopicuschan](https://github.com/aethiopicuschan).

## Usage

Add this tap:

```sh
brew tap aethiopicuschan/tap
```

Then install a cask:

```sh
brew install --cask <cask>
```

You can also install without tapping first by using the fully qualified name:

```sh
brew install --cask aethiopicuschan/tap/<cask>
```

## Available Casks

<!-- CASKS:START -->
| Cask | Description |
| ---- | ----------- |
| [`goimportsruler`](https://github.com/aethiopicuschan/goimportsruler) | Defining and enforcing import rules in Go projects |
| [`nocjk`](https://github.com/aethiopicuschan/nocjk) | A command-line tool to check CJK characters from text. |
| [`purego-lint`](https://github.com/aethiopicuschan/purego-lint) | Check that a Go module is pure Go |
<!-- CASKS:END -->

To list the casks in this tap after tapping it:

```sh
ls "$(brew --repository aethiopicuschan/tap)/Casks"
```

## Updating

```sh
brew update
brew upgrade --cask <cask>
```

## Uninstalling

```sh
brew uninstall --cask <cask>
brew untap aethiopicuschan/tap
```

## Documentation

- `brew help`
- `man brew`
- [Homebrew documentation](https://docs.brew.sh)
- [How to create and maintain a tap](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap)
