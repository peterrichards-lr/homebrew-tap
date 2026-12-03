class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.14/lfr-tunnel-darwin-arm64"
      sha256 "a2891fe52fcd2e4bcf1b92d0d2c6987015e6a1a8595b97d5d8ff688b668cf6ae"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.14/lfr-tunnel-darwin-amd64"
      sha256 "d278f24f3e02ae2584453534792eded93f373bee8d7192684be1c0b860fbc188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.14/lfr-tunnel-linux-arm64"
      sha256 "10dcb2987d789913801d5101aa8c6e92d07787db856e4650b344f39c641aaa46"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.14/lfr-tunnel-linux-amd64"
      sha256 "37d93f9c9f692fd6f118e7bee13a74ea589d64924665c847f4399a6285ffa171"
    end
  end

  def install
    os   = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "lfr-tunnel-#{os}-#{arch}" => "lfr-tunnel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lfr-tunnel -version 2>&1")
  end
end
