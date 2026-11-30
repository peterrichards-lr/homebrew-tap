class LfrTunnel < Formula
  desc "Secure HTTPS tunnel client for Liferay Sales Engineering team"
  homepage "https://github.com/peterrichards-lr/lfr-tunnel"
  version "1.52.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.13/lfr-tunnel-darwin-arm64"
      sha256 "4b849ebc941282fb7142c053aefe0e0367dea79a9b3487182cc82cf374c81485"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.13/lfr-tunnel-darwin-amd64"
      sha256 "8acac0ae21022c4a5f1e8d59f2f5dc54587ad38f0a3e4e79ef7ac9efea756dbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.13/lfr-tunnel-linux-arm64"
      sha256 "27c4a3156464491fe5343fdbc71f97ef8e2a3920d1f2962c6e0986b29d8a9d2e"
    end
    on_intel do
      url "https://github.com/peterrichards-lr/lfr-tunnel/releases/download/v1.52.13/lfr-tunnel-linux-amd64"
      sha256 "6a117e05a039f4a964859288091d2591b01d798689fde1a6efb86df204048a7d"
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
