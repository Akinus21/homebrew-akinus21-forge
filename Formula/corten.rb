class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.109/corten-v0.0.109"
  version "0.0.109"
  sha256 "6ff019408a90c99b051d8da0588e7d159558d2c6a4654ef5cb08989f7aa0ecd1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.109"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5207ed6a26d2191d88b3835d47e764c250526f78513b3619beb68f0460f2c1da"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
