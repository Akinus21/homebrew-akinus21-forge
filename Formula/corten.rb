class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.149/corten-v0.0.149"
  version "0.0.149"
  sha256 "e96bf07368ee0bc6bf0d70e677e5f97635bf2a3dcd105367e6ff0d3e2dcd6c6a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.149"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6dfbeb0a19a38e36095807f826c3eb9ed5ccd101f0063c8cb77f65cdfafbe811"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
