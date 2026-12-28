class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "0.6.0"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.6.0/buildlens-macos-arm64.tar.gz"
    sha256 "80057879d28c9e84817eb90d308de14bd40a6ee350f0f1292182af6e9fb4dc88"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.6.0/buildlens-linux-x86_64.tar.gz"
    sha256 "4f38c51fa4f175c99fbc7dab60f5e6d1f98f0470a25bacc29eb8f23e6a477aa9"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
