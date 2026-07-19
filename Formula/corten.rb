class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.143/corten-v0.0.143"
  version "0.0.143"
  sha256 "57a03c7149e322daadaeac4456fc188ea841bf518e500306fdd90e7e03a3e9ee"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.143"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bd3e179af0953006ff4cf9303a934daeba35a0fe2b35fc058dce41a24b64cec7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
