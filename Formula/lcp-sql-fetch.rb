class LcpSqlFetch < Formula
  desc "A tool that executes local SQL scripts on a Liferay Cloud database via lcp shell and downloads the results."
  homepage "https://github.com/peterrichards-lr/lcp-sql-fetch"
  url "https://github.com/peterrichards-lr/lcp-sql-fetch/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "e4ce42eff0aca1f881501cc656f81ea90f0a7c7c14993e8cad1cfbda5acd5e22"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "#{bin}/lcp-sql-fetch", "--help"
  end
end
