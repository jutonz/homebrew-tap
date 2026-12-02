# jutonz/homebrew-tap

Homebrew formulae for jutonz's tools.

```sh
brew install jutonz/tap/hprb
```

## Formulae

- `hprb` — command-line client for the homepage-rb API. Each `cli-v*`
  release of [jutonz/homepage-rb](https://github.com/jutonz/homepage-rb)
  attaches `hprb.rb`. To publish a release, copy it here:

  ```sh
  gh release download cli-vX.Y.Z -R jutonz/homepage-rb -p hprb.rb \
    -D Formula --clobber
  ```
