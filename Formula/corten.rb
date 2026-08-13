class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.188/corten-v0.0.188"
  version "0.0.188"
  sha256 "c86fe000a5ec8774a4ce206c2f7a6f6fd458a3e552fcf997480f2d55affd1b28"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.188"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "32a6dd31e7b9fcdf5fddf7c90d7f44b8ca463d7954e29aeba00aa51276e4e443"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
