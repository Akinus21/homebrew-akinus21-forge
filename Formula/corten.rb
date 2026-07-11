class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.75/corten-v0.0.75"
  version "0.0.75"
  sha256 "87ee624d9ee51059c8dacd4c95607738721ecb323fa1ff81c91d3a9fe74a6183"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.75"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c4851c1267915b4f4635284b8a10f227f40649fd328f8056c964c9fe03214283"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
