class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.91/corten-v0.0.91"
  version "0.0.91"
  sha256 "ad2d114a17c014f6b5f7b8c0b9987d3a837eef1f5fbd0e6c7a5544ea4f126d25"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.91"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2ea1462d01e986ac68013e51f4469d14b87e9e00b2d2af90c05898ba63def9dc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
