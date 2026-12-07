class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.16/lfr-tunnel-darwin-arm64"
      sha256 "e27e18482bce78c9dcc08a6e4b58c5c5c04acd90659a824e65e3a57a4eddae25"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.16/lfr-tunnel-darwin-amd64"
      sha256 "aaae3ec03b5672cc1af7717e670c6acad232cff75af69bade6bf6e77e896ef99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.16/lfr-tunnel-linux-arm64"
      sha256 "2e7b235ad36cefb8105ee1ff2eadb145675f30ecee5b6f2e5266a39a3cec559e"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.16/lfr-tunnel-linux-amd64"
      sha256 "bd0186bde78a5e9c52afbfa82f4f37ea5ed174c0b21f5077b296d01ee911ff00"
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
