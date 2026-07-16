class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.128/corten-v0.0.128"
  version "0.0.128"
  sha256 "845f76c54150accab6e7b1093515c4b553c127d5505afbf3e34c7fd2467d87be"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.128"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5111b5920dd847393d5da60588c89a1e187b51ecc43303798a92f6d38fa6ab3b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
