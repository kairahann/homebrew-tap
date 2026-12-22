class Acg < Formula
  desc "Offline gate that catches secrets, unsafe hooks, and bad AI agent configs"
  homepage "https://github.com/kairahann/agent-config-gate"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.1.0/acg-aarch64-apple-darwin"
      sha256 "a1743c4adbc9cd3d60d04fe09b1f50ba227ac104e6f6b693250e64c7fd0766f9"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.1.0/acg-x86_64-apple-darwin"
      sha256 "6875320464847222c8fb1a06a8078befe23bd9c380ec2611711b097d36d3e88b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.1.0/acg-aarch64-unknown-linux-musl"
      sha256 "6d27597a1955ae3712831981e2b69f475b7a8aef988eca3aa1c39ae64c0b2118"
    else
      url "https://github.com/kairahann/agent-config-gate/releases/download/v1.1.0/acg-x86_64-unknown-linux-musl"
      sha256 "315ed72ccffc3353ffd6b91cbcf2a3d65385ebc74fd9a0c88bd93828c9d0a52e"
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
