class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.65/corten-v0.0.65"
  version "0.0.65"
  sha256 "8fe04fa12e1153db79087c0568af0409ce97b9ef346dc4cae9bdeefd5bc7d1d5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.65"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "601632929a9d7313101398c21b674d4c5dcb0d03b134d3f3614a1451cd2d8767"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
