class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "1.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v1.0.0/buildlens-macos-arm64.tar.gz"
    sha256 "9ae97d87d1145b0d1d11f75a6f9f99a452894debeb8c2e2234961a88489715b1"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v1.0.0/buildlens-linux-x86_64.tar.gz"
    sha256 "26362315ea767656557b82e921199658677ac166a3f562cf5ec11a80c60a498f"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
