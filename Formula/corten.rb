class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.223/corten-v0.0.223"
  version "0.0.223"
  sha256 "761224d4dc9b1f94caad739b3f03eec33c0cc4514f6d6cb8deb9facba37d0cc7"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.223"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "539f6d431e6c40edf9c74ad9978dc877ac5ad7f89dc65206e0780b3b64b322a1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
