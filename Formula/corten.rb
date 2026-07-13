class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.103/corten-v0.0.103"
  version "0.0.103"
  sha256 "1884bf35a3ce5b271797220b6fc32159dd106a688d2ba7e61adf981a976e76bf"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.103"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f9697b0aa8388a83c463379cf16ba0039b28539f8a5308de7be59509fdf32079"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
