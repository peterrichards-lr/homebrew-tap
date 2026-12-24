class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.23/lfr-tunnel-darwin-arm64"
      sha256 "2531246edeb71cdfa096f340358f423ce8717179cc3737a4c7754760db56340b"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.23/lfr-tunnel-darwin-amd64"
      sha256 "9f5dd647e25b32e530dbbfe83e5e2015accb4b44d3997b54afa84932dca8c3e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.23/lfr-tunnel-linux-arm64"
      sha256 "b917bbd8682f5d13369a2324566e9a47ceb5fbaabdb3f63f27ca9d89ce499366"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.23/lfr-tunnel-linux-amd64"
      sha256 "a2abeb636dc29b0e62953ae28feec1799884d350c485bd5636b8b82853330938"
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
