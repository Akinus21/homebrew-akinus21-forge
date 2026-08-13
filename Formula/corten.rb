class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.179/corten-v0.0.179"
  version "0.0.179"
  sha256 "8ae19e7c6b425b80c4047d3df3b7eb425f89118b6ffa844a5a7b2c335544e51e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.179"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "09530bca6ab1f0d3e0630fdf384313a160b86f01ff6aa0a7d5466a3fe139d3d8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
