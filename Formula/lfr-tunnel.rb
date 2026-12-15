class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.19/lfr-tunnel-darwin-arm64"
      sha256 "54d45e8fc9c00488344e44507b10df2d8d0b9a81a17b6b0c1d2f39f23961ba96"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.19/lfr-tunnel-darwin-amd64"
      sha256 "ddc7efbf8f9a9d8358632e7e8fe64659987688b8b98d7cbf9ded6bf396476877"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.19/lfr-tunnel-linux-arm64"
      sha256 "1a89b7427f925346d13ac9ccfa5de0b2cba29477558fe440d4a7ef2de6d9eaed"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.19/lfr-tunnel-linux-amd64"
      sha256 "9c1d8760b023170c2807865bd7acb3a6d254a819c7157cf3d404f9f9231fbfc3"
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
