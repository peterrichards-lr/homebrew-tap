class LcpDbReset < Formula
  desc "A Liferay Cloud utility to reset the database schema."
  homepage "https://github.com/peterrichards-lr/lcp-db-reset"
  url "https://github.com/peterrichards-lr/lcp-db-reset/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "09aa01f55745c4898b20977ec39ab9be162a7771372bc84bf8bcd624330f0f9e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/lcp-db-reset", "--help"
  end
end
