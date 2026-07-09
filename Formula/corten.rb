class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.63/corten-v0.0.63"
  version "0.0.63"
  sha256 "0da57133094380a937c8494f3890da9eec24bfca184d73751b5aef6c57ee946b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.63"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "914cc054aa5b6a71e18033113f92298903cffdf3f0fc48a87e3ad23483756c01"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
