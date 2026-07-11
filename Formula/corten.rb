class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.78/corten-v0.0.78"
  version "0.0.78"
  sha256 "4b0681c1b2dc18b3a394cc4866797d64b77c06ce236a9be09ac88e56c35b1c44"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.78"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "31a226b0c3e09d9a7912cd529d3222e3d6eae1ed7de55e05bd00ea94c825182a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
