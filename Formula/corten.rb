class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.92/corten-v0.0.92"
  version "0.0.92"
  sha256 "61893c52c2bbf802ef5598b37a2da088c1698b5268225d2c4dcee0fd7ab9d5fb"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.92"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c12f4ab9b08a05792da263f7b1f1e9dfc57beb701949ae9ff9bf352ebde4f2a2"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
