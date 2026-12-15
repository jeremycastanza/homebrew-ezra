# homebrew-ezra

Homebrew tap for Ezra, a spec-driven development CLI for AI coding agents.

Ezra's releases are private. Installing and upgrading need a GitHub token with read access to them: a fine-grained token with access to `jeremycastanza/ezra-cli` and the **Contents: Read-only** permission.

## Install

```sh
export HOMEBREW_GITHUB_API_TOKEN=<token>   # put this in a shell file you don't commit
brew tap jeremycastanza/ezra
brew install jeremycastanza/ezra/ezra
```

Use the full name `jeremycastanza/ezra/ezra` the first time: it also tells Homebrew to trust the formula, which it requires for formulae from third-party taps.

## Update

```sh
brew update
brew upgrade ezra
```

`brew update` fetches the new formula; `brew upgrade` alone can miss a release.

## Verify

```sh
ezra --version
which -a ezra   # if the version is wrong, another copy comes first on PATH
```
