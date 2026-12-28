#!/usr/bin/env python3
"""Sync Homebrew, Scoop, and vcpkg manifests from a release SHA256SUMS.txt file."""

import argparse
import json
import pathlib
import re
import sys


def parse_checksums(path: pathlib.Path) -> dict[str, str]:
    sums: dict[str, str] = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        parts = line.strip().split()
        if len(parts) >= 2:
            sums[parts[1].lstrip("*")] = parts[0].lower()
    return sums


def update_homebrew(path: pathlib.Path, version: str, sums: dict[str, str]) -> None:
    mac_sha = sums["buildlens-macos-arm64.tar.gz"]
    lin_sha = sums["buildlens-linux-x86_64.tar.gz"]
    content = f'''class Buildlens < Formula
  desc "Zero-dependency C++20 CLI tool for C++ build bottleneck & include-graph analysis"
  homepage "https://github.com/dineshjingar2001/buildlens"
  version "{version}"
  license "MIT"

  on_macos do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v{version}/buildlens-macos-arm64.tar.gz"
    sha256 "{mac_sha}"
  end

  on_linux do
    url "https://github.com/dineshjingar2001/buildlens/releases/download/v{version}/buildlens-linux-x86_64.tar.gz"
    sha256 "{lin_sha}"
  end

  def install
    bin.install "buildlens"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/buildlens --version")
  end
end
'''
    path.write_text(content, encoding="utf-8", newline="\n")


def update_scoop(path: pathlib.Path, version: str, sums: dict[str, str]) -> None:
    data = json.loads(path.read_text(encoding="utf-8"))
    data["version"] = version
    data["architecture"]["64bit"]["url"] = (
        f"https://github.com/dineshjingar2001/buildlens/releases/download/v{version}/buildlens-windows-x86_64.zip"
    )
    data["architecture"]["64bit"]["hash"] = sums["buildlens-windows-x86_64.zip"]
    path.write_text(json.dumps(data, indent=4) + "\n", encoding="utf-8", newline="\n")


def update_vcpkg(path: pathlib.Path, version: str) -> None:
    data = json.loads(path.read_text(encoding="utf-8"))
    data["version"] = version
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8", newline="\n")


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync buildlens packaging manifests.")
    parser.add_argument("--version", required=True, help="Release version without leading v (e.g. 0.7.0)")
    parser.add_argument("--checksums", required=True, help="Path to SHA256SUMS.txt")
    args = parser.parse_args()

    version = args.version.lstrip("v")
    if not re.match(r"^\d+\.\d+\.\d+$", version):
        print(f"Invalid version: {version}", file=sys.stderr)
        return 1

    root = pathlib.Path(__file__).resolve().parent.parent
    sums = parse_checksums(pathlib.Path(args.checksums))
    required = [
        "buildlens-linux-x86_64.tar.gz",
        "buildlens-macos-arm64.tar.gz",
        "buildlens-windows-x86_64.zip",
    ]
    missing = [name for name in required if name not in sums]
    if missing:
        print(f"Missing checksums for: {', '.join(missing)}", file=sys.stderr)
        return 1

    update_homebrew(root / "packaging" / "homebrew" / "buildlens.rb", version, sums)
    update_scoop(root / "packaging" / "scoop" / "buildlens.json", version, sums)
    update_vcpkg(root / "packaging" / "vcpkg" / "vcpkg.json", version)
    print(f"Updated Homebrew, Scoop, and vcpkg manifests to v{version}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
