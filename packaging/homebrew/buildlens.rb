class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "0.7.1"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.7.1/buildlens-macos-arm64.tar.gz"
    sha256 "70b32937d209769adbfb7a55f13788a3af4e743c50ea1127cd2f3db09dac0a71"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v0.7.1/buildlens-linux-x86_64.tar.gz"
    sha256 "fbbcb034117a08136851f1e17f86ed9bdb99846f98ad7bbbceeecdd1176942c4"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buildlens --version")
  end
end
