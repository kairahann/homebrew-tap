class Acg < Formula
  desc "Offline, read-only pre-merge CI gate for Antigravity, Claude Code, and OpenCode agent configurations"
  homepage "https://github.com/kairahann/agent-config-gate"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.0/acg-aarch64-apple-darwin"
      sha256 "18b85ee00e63173ba04c6fc73fa9fa2045ef3013c1587fe72283d443c1a71489"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.0/acg-x86_64-apple-darwin"
      sha256 "30462096bcd68ae5163f72f36906c9830b0b41d0a2f4175895a400166041e9c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.0/acg-aarch64-unknown-linux-musl"
      sha256 "c44237da8de9aadd97ef602b5abe00fb268449917014422ec48cd3a5a1f1e33e"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.0/acg-x86_64-unknown-linux-musl"
      sha256 "92722017da3e707ee69a3271cf392a0ee7a7e2b212bd2d5247ca2972024a7273"
    end
  end

  def install
    binaries = Dir["acg-*"]
    odie "expected single acg release binary in buildpath" unless binaries.length == 1
    bin.install binaries.first => "acg"
  end

  test do
    assert_equal "acg #{version}", shell_output("#{bin}/acg --version").strip
  end
end
