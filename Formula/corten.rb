class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.185/corten-v0.0.185"
  version "0.0.185"
  sha256 "522bd85707abd5af63ec71e5d52271fa6e60083f44c901850293865cd1645ce6"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.185"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6d841b72fedbd2079b09f6f0afd4e1b461da96a5ffdb5318cc9f0d4c805f14a6"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
