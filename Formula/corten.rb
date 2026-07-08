class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.56/corten-v0.0.56"
  version "0.0.56"
  sha256 "9e9e43c3bc12e6f15171585fa049245c53b7a8b20fa88215b652aed9e1d4d2b5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.56"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8beb75d51b3a8598ae1774839119ac740f49c1048fcaf666e93aeda0491c76f8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
