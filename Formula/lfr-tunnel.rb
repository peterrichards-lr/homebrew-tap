class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.21/lfr-tunnel-darwin-arm64"
      sha256 "fb4dfa5d66673815ee698de8dba41e4b2dd9ed73d081998a9a466366a94eca68"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.21/lfr-tunnel-darwin-amd64"
      sha256 "0ea96d76d74a9782ec328b6da5ef8271e147032f48717f349b6548aa127b9fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.21/lfr-tunnel-linux-arm64"
      sha256 "79fa2111038ae28986f9e7f3ce746f0dddb9a4e160bb7e59d5e74420efdc3205"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.21/lfr-tunnel-linux-amd64"
      sha256 "9fe27c8b4396cd23f4efb1b2d7cf99c7511d2ff8be23421458d4bcbb02282171"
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
