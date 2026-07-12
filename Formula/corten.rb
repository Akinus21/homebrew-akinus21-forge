class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.102/corten-v0.0.102"
  version "0.0.102"
  sha256 "eb8324cf45373cded75162e8fd9f368b8422338d367785cad3b620a804c3d30b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.102"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5260c93059d14ab1241e5a35a9a14acfb16a8b5e630f6fa1c4c2e01236ce9749"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
