class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.127/corten-v0.0.127"
  version "0.0.127"
  sha256 "6c71107391be3346eae09655084db4d82d60f58fb186210fc5862d9e074a1376"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.127"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7b91e0f2316cf7abbd41754ac5ac8f7bbdc44215597488780ba036917d90f446"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
