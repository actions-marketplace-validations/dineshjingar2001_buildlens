class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "0.7.0"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.7.0/buildlens-macos-arm64.tar.gz"
    sha256 "d649864e052211b51e0cfa99c70cd6ec3426f486c8d2a741c2b90c6cdcfe1a1b"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.7.0/buildlens-linux-x86_64.tar.gz"
    sha256 "32bc35bf38397c3468c7cf8a3d21b9abeba5bd67bdce766e527a82912ff28100"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
