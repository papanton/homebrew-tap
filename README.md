# papanton/homebrew-tap

Homebrew tap for [Bazel Broker](https://github.com/papanton/bazel-broker).

```sh
brew tap papanton/tap
brew trust papanton/tap   # one-time: Homebrew gates third-party taps
brew install --cask bazel-broker --appdir="$HOME/Applications"   # no admin needed
brew install brokerctl             # CLI
```
