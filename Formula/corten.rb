class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.99/corten-v0.0.99"
  version "0.0.99"
  sha256 "6e60d282a0e3668d2269712d00ebe266f9ac9aaeca08caaed2632987a75d6234"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.99"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f178c62cbe1469a92b3e4ae46c156466ceeb0fe527bc1d07d289f51687f332e8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
