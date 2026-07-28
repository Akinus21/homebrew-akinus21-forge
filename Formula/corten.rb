class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.164/corten-v0.0.164"
  version "0.0.164"
  sha256 "5d8303a4e4ba9aa811e80f56f7b9a87742d55297c325988d0c108ed960a73210"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.164"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "746740ac2a1d245c70844290949a060d51becf67b81841adbe45df07d959fa64"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
