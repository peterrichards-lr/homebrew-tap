class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.22/lfr-tunnel-darwin-arm64"
      sha256 "78452d8f16d1d2bda8e659822abe9600601f0cc561fb9ef1aeadf17ec94da94d"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.22/lfr-tunnel-darwin-amd64"
      sha256 "4f18e2a8bbd6fd5fc455156f617c05b456a038021c407353793606d646dea283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.22/lfr-tunnel-linux-arm64"
      sha256 "7693a48bada880e0504f5c0d559a51509aa2384bfb13cc7c30dc2826d02a996a"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.22/lfr-tunnel-linux-amd64"
      sha256 "7be048af858c1693b67b9e1cd976b559b42c0d9cf06faac440601f9c29229b17"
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
