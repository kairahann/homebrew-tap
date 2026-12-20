class Acg < Formula
  desc "Offline, read-only pre-merge CI gate for Antigravity, Claude Code, and OpenCode agent configurations"
  homepage "https://github.com/kairahann/agent-config-gate"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.1/acg-aarch64-apple-darwin"
      sha256 "813ff15f9624af8d88c918096fc7e7cae1ff7124030cbcd70cedb6e77dcc416e"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.1/acg-x86_64-apple-darwin"
      sha256 "7facd19df5360f2a3d265ddd7000dcf46f3eb5eb2d81819d5b5a01695c17b11d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.1/acg-aarch64-unknown-linux-musl"
      sha256 "cbc98d07e88870ce8984f8436acb3b936d6cba34ed0bcaae941d284d407ecade"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.0.1/acg-x86_64-unknown-linux-musl"
      sha256 "f97b7afcfd6ed973987858cb6a1b361d7dc11e51a801a50f700b0dd519e7b3b4"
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
