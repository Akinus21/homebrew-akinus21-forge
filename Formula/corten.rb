class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.181/corten-v0.0.181"
  version "0.0.181"
  sha256 "68467a702a6fa62012d601598ee18e8d88e80dcb57bd047e6c41b1e9adffd4a5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.181"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0df01d5ebfbce2a4bd7bb90273b53b1d3138a2a4490ecc9a19b290d166556a1a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
