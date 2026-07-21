class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.152/corten-v0.0.152"
  version "0.0.152"
  sha256 "d3b4db376f4ea3f964cf351a319a6c55613b199a4ab23446a81e442c47fb5162"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.152"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dd47b5879a73fcc1e06765299d4a4048650d6df9c7aa584e323606df856c5ba6"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
