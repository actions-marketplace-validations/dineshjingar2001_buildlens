class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "0.8.0"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.8.0/buildlens-macos-arm64.tar.gz"
    sha256 "c30408264573a2311d2f6691b73ffc82086e977e5d21c337b32b6baad36531ae"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.8.0/buildlens-linux-x86_64.tar.gz"
    sha256 "94bce34ab1879b82564db7165ba41f66a07cbb403b0edd435e846d7ea6d85a94"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
