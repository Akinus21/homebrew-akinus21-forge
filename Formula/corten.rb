class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.183/corten-v0.0.183"
  version "0.0.183"
  sha256 "34611745f2664963053712846619172f423c6c829a84221ff4ac842f66a837ac"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.183"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e582b3caec74afdeb43cb0d95fbeb9d779b07fef23e038b2b53103de33f2d788"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
