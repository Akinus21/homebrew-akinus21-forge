class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.178/corten-v0.0.178"
  version "0.0.178"
  sha256 "44932eebaef46bcad690a41f0ee656fc469c75aa25c4eabbe2ff907bdefa56cc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.178"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c9c7f129d58ea747c525f3688168a01bc1a28ba1acb2981c520b4a5e547ce9e8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
