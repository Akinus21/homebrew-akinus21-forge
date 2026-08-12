class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.169/corten-v0.0.169"
  version "0.0.169"
  sha256 "3d48549db8e92d2596464506fb4015dbb54af701d2be572f0536f66c596c2d06"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.169"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "139199a31a442a2cd32519e8378ce9d7da2dcde7e3f6562355f2321ee2796a26"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
