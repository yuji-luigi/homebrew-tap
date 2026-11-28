# Homebrew tap

Install the VPN CLI and/or its macOS menu bar app on Apple Silicon:

```sh
brew install yuji-luigi/tap/vpn
brew install --cask yuji-luigi/tap/vpn-menu
```

If Homebrew asks you to trust the third-party packages, run `brew tap yuji-luigi/tap` and then
`brew trust --formula yuji-luigi/tap/vpn` and/or `brew trust --cask yuji-luigi/tap/vpn-menu` before retrying.

The app bundles a CLI, so it doesn't require the standalone formula. Both use Homebrew OpenVPN and
read your own trusted `~/vpn/*.ovpn` profiles. The app requires macOS 13 or later. It is ad-hoc signed,
not notarized; if macOS blocks first launch and you trust the release, use **System Settings →
Privacy & Security → Open Anyway**.

- [Public CLI and menu app downloads](https://github.com/yuji-luigi/homebrew-tap/releases)
- [VPN source repository](https://github.com/yuji-luigi/vpn)
- [VPN Menu app source (`macos/`)](https://github.com/yuji-luigi/vpn/tree/main/macos)

The two Homebrew recipes pin SHA-256 checksums for the release ZIPs. Use the cask or `vpn gui install`
for the menu app, not both, to avoid having two copies.
