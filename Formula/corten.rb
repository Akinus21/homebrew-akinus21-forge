class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.58/corten-v0.0.58"
  version "0.0.58"
  sha256 "2301c35fc0eb8d393787aeeadc512b18f69efb1de59f6b77c61ee8798f254e58"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.58"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bcfd50215903f9b7f3943e6d737dcbde6d4065039d5401b97d0d7bf6868a313c"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
