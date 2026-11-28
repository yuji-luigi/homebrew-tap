cask "vpn-menu" do
  version "0.1.1"
  sha256 "d268a7d63dc956797a8e6bf6dfda07cea788a09ac0ce36c45776a3dc55be1c22"

  url "https://github.com/yuji-luigi/homebrew-tap/releases/download/vpn-v#{version}/vpn-menu-macos-arm64.zip"
  name "VPN Menu"
  desc "Menu bar companion for the VPN OpenVPN client"
  homepage "https://github.com/yuji-luigi/vpn/tree/main/macos"

  depends_on arch: :arm64, macos: ">= :ventura", formula: "openvpn"

  app "VPN Menu.app"

  caveats <<~EOS
    VPN Menu is ad-hoc signed, not notarized. If macOS blocks it on first launch
    and you trust the release, open System Settings → Privacy & Security → Open Anyway.
    Put trusted OpenVPN profiles in ~/vpn/ to use the app.
  EOS
end
