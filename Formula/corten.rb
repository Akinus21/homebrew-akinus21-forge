class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.193/corten-v0.0.193"
  version "0.0.193"
  sha256 "7480079769ebc4b5fcf1f8188ea81e66ae4c5b5a5ec197341687bc49495c6eab"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.193"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4df0d3dcd1b14f9c8523fed39222be0a6413a2797483b84dd150ed788ce3a204"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
