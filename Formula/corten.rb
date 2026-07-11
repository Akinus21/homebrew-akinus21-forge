class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.74/corten-v0.0.74"
  version "0.0.74"
  sha256 "8760099de70d0e021a9e3cfe2c8d4d5ae3558b54644d215b537e838aa0e1dadf"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.74"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ce2664e9f813999cb18e2b6aec1311b3d61549f0c084636834580e835237d672"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
