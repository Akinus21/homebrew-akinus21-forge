class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.146/corten-v0.0.146"
  version "0.0.146"
  sha256 "e04e77afff3249225f1fdf0500dd24b0f47d9c56fe6de841b09769b190a18118"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.146"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ea93dff1e29a1737caf713b07f25f76b09e3d07511598451a10af8bd86f72cdf"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
