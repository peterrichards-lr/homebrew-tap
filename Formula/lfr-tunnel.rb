class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.15/lfr-tunnel-darwin-arm64"
      sha256 "796cb244394e18cc32e09a9b5e261a24d4d53d38c64bb8fbb8d30e913e7ac707"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.15/lfr-tunnel-darwin-amd64"
      sha256 "31d16aac9d5c85c87d6f3a12038ac94c1e7ca3136d5317bb706f6cc12a522b94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.15/lfr-tunnel-linux-arm64"
      sha256 "7f47d9a65e6705f0d8e793720cb04762fbb034f26334e9d46b2975a9523ee8f0"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.15/lfr-tunnel-linux-amd64"
      sha256 "7e05e894ceca9fda4cb74755d9cfdb15164acdd5732bf21f249eb4039fd43a74"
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
