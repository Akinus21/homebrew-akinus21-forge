class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.213/corten-v0.0.213"
  version "0.0.213"
  sha256 "7ae058a88309c807fa9add6682c2b3c867d2ce04060a4055d8b38c0aa8c18506"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.213"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "25b08518a7c43a13b63c4ae50149169ebf750d520291c8eb676c9e1247ed822f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
