class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.113/corten-v0.0.113"
  version "0.0.113"
  sha256 "4b538a68617010ffbc4d482f54496615bab93015a5176999d06bd467c1bca1b1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.113"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d25c4a6a2faf0940b2be7e077fd02a79b9a44d0bb076424446968cb63f35de76"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
