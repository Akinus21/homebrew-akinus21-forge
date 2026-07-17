class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.137/corten-v0.0.137"
  version "0.0.137"
  sha256 "eb811ebac1bd78a2cb0a036b1f93c8161674de7de7d40b1479009383d4d1c6ff"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.137"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a33312d32b80c8ce494277d1f92c5d240d92cbd130fbba1a447896521e738982"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
