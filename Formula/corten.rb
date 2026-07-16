class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.125/corten-v0.0.125"
  version "0.0.125"
  sha256 "fed1dfd5d0f769e343a1c8e1a52c8653e8bf80bbb472eb935b5148b6590ab81a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.125"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8d76abfcc2bd223c8617f99694c82ee6184f55359ed2db2351ef4365f1f803a7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
