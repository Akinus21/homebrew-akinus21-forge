class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.70/corten-v0.0.70"
  version "0.0.70"
  sha256 "2f362d4af57879dd9e14045cab9db62106476709bf409f8907d3014e0eb77b26"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.70"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6c28e8ae58dbaf4c0f99cd850636e4ddb25459bea323377ce2727e2a85e21a1b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
