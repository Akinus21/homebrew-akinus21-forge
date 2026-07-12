class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.93/corten-v0.0.93"
  version "0.0.93"
  sha256 "2dcbd83faac7ff97145e75de8b8106f588cfb34f4f909befbe2beee91ebef0f4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.93"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5710a174e15278735f15b3a400fc041eb92c6adfa09a7ac2b72c91d9e9e3c9f0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
