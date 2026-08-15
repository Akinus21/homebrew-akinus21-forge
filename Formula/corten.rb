class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.222/corten-v0.0.222"
  version "0.0.222"
  sha256 "ef196f43a8d6cabd51d941a5b47bb946ee1368e0a3ca9b53f4d76dd474e964c1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.222"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ae6641818dd8ce9266d684aa3a77d464b7b752231630762ccd5a318d947a8ad5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
