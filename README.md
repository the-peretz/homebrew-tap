# Skill-Share Homebrew tap

Install the command-line client on a computer with Homebrew.

```sh
brew tap the-peretz/tap
brew install the-peretz/tap/skill-share
skill-share --version
```

Connect to a running [Skill-Share server](https://github.com/the-peretz/Skill-Share) using your portal origin.

```sh
skill-share login --origin https://skills.example.org
skill-share search meeting
```

Check the code on your device before approving it in the portal. See the [client guide](https://github.com/the-peretz/Skill-Share/blob/main/docs/clients.md) for local file handling and synchronization.

The formula installs the verified CLI wheel from [GitHub Releases](https://github.com/the-peretz/Skill-Share/releases). The server is deployed separately.

## Update or uninstall

```sh
brew update
brew upgrade the-peretz/tap/skill-share
brew uninstall the-peretz/tap/skill-share
brew untap the-peretz/tap
```
