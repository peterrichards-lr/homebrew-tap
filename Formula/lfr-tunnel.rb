class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.17/lfr-tunnel-darwin-arm64"
      sha256 "47782eb232d87a5457b639a9735e2053b454bfc06d7bf77c5bbd19449c7e6874"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.17/lfr-tunnel-darwin-amd64"
      sha256 "4e04db2d858a4cbdb7e9299c78796aa5c732fe3e81305935f934a40b7fab564b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.17/lfr-tunnel-linux-arm64"
      sha256 "24dda54a15dcc3f5927fe453e7a3bfc46ef7975182324e48559eaa27b4ccd3a7"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.17/lfr-tunnel-linux-amd64"
      sha256 "1e5b7b2c30a336421474f94d44d8c23889be557e3dd52c162b859d6e3ab074d8"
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
