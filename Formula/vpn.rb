class Vpn < Formula
  desc "OpenVPN command-line client with Keychain and route management"
  homepage "https://github.com/yuji-luigi/vpn"
  url "https://github.com/yuji-luigi/homebrew-tap/releases/download/vpn-v0.1.1/vpn-cli-macos-arm64.zip"
  version "0.1.1"
  sha256 "fce0423760cd7b5656b29255d198a7398235b70d6b10ecbd678f7ebd75f33a43"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "openvpn"

  def install
    bin.install "vpn"
  end

  test do
    assert_match "vpn #{version}", shell_output("#{bin}/vpn --version")
    ENV["VPN_STATE_DIR"] = testpath.to_s
    assert_equal '{"state":"disconnected"}', shell_output("#{bin}/vpn status --json").strip
  end
end
