class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.20/lfr-tunnel-darwin-arm64"
      sha256 "0a83611411f73d9fbca48794e50201c1f29ead7fafeae367363e0c3a3671d951"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.20/lfr-tunnel-darwin-amd64"
      sha256 "7e3d69f3fc76fbc411aa341aa3353cae52ca113bd6d7277cdcdf5fd09ffa54ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.20/lfr-tunnel-linux-arm64"
      sha256 "71cedcf8a516a54de2df57ddbf32770f73b0ca3936db2a414786d32bbf54e70f"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.20/lfr-tunnel-linux-amd64"
      sha256 "948f73118247e5bc782ca5fbbaa5de852e39e5ae1cee406335251b908530a4ae"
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
