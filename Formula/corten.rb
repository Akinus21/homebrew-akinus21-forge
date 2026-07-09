class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.62/corten-v0.0.62"
  version "0.0.62"
  sha256 "5d904bf5f8163916ca54eab6fc11ffbe170b3c17876f1fc38e69d70f8fbb9a96"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.62"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6fb0b42bae99d80788aaa5b731d9e0139f5e4fc56e8f0cbe93760b1984eda182"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
