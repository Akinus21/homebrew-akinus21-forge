class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.84/corten-v0.0.84"
  version "0.0.84"
  sha256 "23f56c38bdf4f18429f59286f8876f841b2f5897e02f65c15fd6019c57c25b3a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.84"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d0e90c44352e7b0f1809408c0d294943998708de49efd7951b9d26b05a34162c"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
