class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.176/corten-v0.0.176"
  version "0.0.176"
  sha256 "790d6c6244da0bafbecea415d2139039f097c1c5f15eb52d5d88672bf5b5d2ab"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.176"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3cfceab94f362a4a723a1c1edc1e9621454a8dadf426a16b9e6bb81c101e0013"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
