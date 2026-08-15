class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.224/corten-v0.0.224"
  version "0.0.224"
  sha256 "121de3d32b82e7db9cb4b71d3255338d5d13b3d198bf5262e22653e8ac359e0c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.224"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "efe6bec25a35b2dfde0a98bbd6c06a2810e5853cb85fe25f845b5a8f3b5fc3cc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
