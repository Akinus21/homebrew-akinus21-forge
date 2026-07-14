class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.114/corten-v0.0.114"
  version "0.0.114"
  sha256 "2c3d854873ab9bf4873aa72411beee289937dbe5b1a96c1ace4c66484d4dcf74"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.114"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "31f5fc43bb2e54df5d0f2d7e6c5fdeb9e1002c71629e339b1005cc76504d41b2"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
