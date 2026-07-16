class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.131/corten-v0.0.131"
  version "0.0.131"
  sha256 "89de9ab8f53f24972a045453f458591624205a67e0894261b77a9933b2280e44"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.131"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2deaade64fcfedd083c8f83133d5c9699dd0575919db0b53ab8aa2f7ee6ead0c"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
