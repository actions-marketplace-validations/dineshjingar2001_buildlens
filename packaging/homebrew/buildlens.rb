class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "0.9.0"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.9.0/buildlens-macos-arm64.tar.gz"
    sha256 "330994e775c6a97a21a1c1dc913c5f7ff91f1b9ed29028de2c1266226a08f486"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.9.0/buildlens-linux-x86_64.tar.gz"
    sha256 "3b475370c7714c66876abe6f057818e7ae4431278e28a1af9814d85e8e690ae2"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
