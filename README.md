# Homebrew tap for Bonsai

Install [Bonsai](https://github.com/strozynskiw/bonsai), a TUI coding agent with multiple LLM provider backends, from its prebuilt release binary:

```sh
brew install strozynskiw/bonsai/bonsai
```

Homebrew manages upgrades for this installation, so Bonsai defers its built-in self-updater:

```sh
brew update
brew upgrade bonsai
```

Uninstall it with:

```sh
brew uninstall bonsai
```

## Other installation methods

Without Homebrew, use Bonsai's verified binary installer:

```sh
curl -fsSL https://raw.githubusercontent.com/strozynskiw/bonsai/master/install.sh | sh
```

To build from source, follow the [installation guide](https://github.com/strozynskiw/bonsai/blob/master/docs/getting-started.md).
You can also download the [release archives](https://github.com/strozynskiw/bonsai/releases).

## Maintaining the formula

After a CLI release, the [tap updater](https://github.com/strozynskiw/bonsai/actions/workflows/update-homebrew-tap.yml)
verifies the signed manifest and opens a pull request with the four archive
URLs and checksums. Homebrew infers the version from the URLs.

Review the formula diff against the release. Wait for the Tests workflow
to audit, install and test it on Intel and Arm Macs and on x86-64 and Arm64
Linux. Merge the newest passing update into `main` to make it available
to users. A successful upstream release alone leaves the tap unchanged.
