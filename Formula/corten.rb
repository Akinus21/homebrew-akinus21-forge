class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.66/corten-v0.0.66"
  version "0.0.66"
  sha256 "1d8e12ef867ca473ee457840f4f507234e6f44d1358b7f34995dad5b2a65c076"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.66"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "64330fbd4f68a3a240375cb9cac4103a881693ebac84f82c845d03dd6921f5ee"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
