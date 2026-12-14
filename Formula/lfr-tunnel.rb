class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.18/lfr-tunnel-darwin-arm64"
      sha256 "ffff673c7f7fdf106a86c608a3db079ffebaa7d00a848c3252eb5b03bf7fe785"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.18/lfr-tunnel-darwin-amd64"
      sha256 "22436286e3f6799a2327e53200b734711c99678e290f0fac4d374b19ddad783e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.18/lfr-tunnel-linux-arm64"
      sha256 "da099a444a64909fcfc9b0abd0be511050e6a3e132fdfc0aa32aa57c521c7c0a"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.18/lfr-tunnel-linux-amd64"
      sha256 "ec2f49374c1da8120e07abc6c6226c4d6e0debb8056f90d5b5d1209b45c0993d"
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
