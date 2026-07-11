class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.82/corten-v0.0.82"
  version "0.0.82"
  sha256 "947b626b958c63e32168e3c700214cd39f791ffead0486ad8007c9db7669c86a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.82"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "eafaf5261e584653ea681fbc2d25a154e38775a46218c1c08ef5a9a8bbbbcdb0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
