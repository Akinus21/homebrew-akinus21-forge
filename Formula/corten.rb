class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.190/corten-v0.0.190"
  version "0.0.190"
  sha256 "64b333ceb3f4c51a8b411f071b1136155cab6c7eccf9bcfa4fac824634578b88"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.190"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2560861aaca64da22fd15ab45bf623c802137976847b2300f6fe3e1b9e52fca9"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
