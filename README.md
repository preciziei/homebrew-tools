# homebrew-tools

A personal Homebrew tap.

```sh
brew tap preciziei/tools
brew install steamcompat
```

`steamcompat` manages Steam compatdata (Proton prefixes). The formula is `Formula/steamcompat.rb`.

`Formula/steamcompat.rb` still needs `REPLACE_WITH_SHA256` set to the checksum of the `v1.0.0` tarball before `brew install` will succeed.
