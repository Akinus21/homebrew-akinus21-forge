class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.151/corten-v0.0.151"
  version "0.0.151"
  sha256 "8cd255e02e4be3cec3d47b5e5f309b0305e80acf8fc4eec77064a21312f5c05f"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.151"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2281ecc077d100bb35e817bab3d5afaec1a59001a84110bf1f418d7c34c7802f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
