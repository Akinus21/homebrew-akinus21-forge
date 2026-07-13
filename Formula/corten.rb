class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.104/corten-v0.0.104"
  version "0.0.104"
  sha256 "1152fb095ffbf2dbd91a698b927b23354f45577233855776da9d297f3e430ca9"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.104"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3d15f48ba2891453912c3d99c32e644c063eb11699ae07a5fda92bb5131ce74e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
