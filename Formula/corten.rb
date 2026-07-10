class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.71/corten-v0.0.71"
  version "0.0.71"
  sha256 "3be85e86566490d82e1484d31c608d211b92cda4fd6ade087f49cf8e3a90440d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.71"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ed9644741453ed556d667529a2df400c2e41891948be6e4aecf757782a58ee5b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
