class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.175/corten-v0.0.175"
  version "0.0.175"
  sha256 "d5366946cc21d1df1cc3454453e44d896eedb907b66ea0cee6a3ef82a917f64f"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.175"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2f0b88edb179ec48a7dad2c3797b9260fa7436b6378c95d83b3b163b4a008d26"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
