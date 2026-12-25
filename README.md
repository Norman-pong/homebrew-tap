# Norman-pong Tap

## How do I install packages?

`brew install norman-pong/tap/<package>`

You can also run `brew tap norman-pong/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "norman-pong/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
