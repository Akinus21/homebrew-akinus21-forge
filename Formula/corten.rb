class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.214/corten-v0.0.214"
  version "0.0.214"
  sha256 "0cc27ecbcb5fcb2eb79fa912b4c1b787fffc62d176bd7a681e3a0d0cca128620"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.214"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1554d856aa971136b655ddd872f165623bf5dc8bfc0c1c0646a6190aaa1c062e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
