class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.207/corten-v0.0.207"
  version "0.0.207"
  sha256 "b441102c03df6dc62a3ce2126b7c087f0b1fcd8060543ca036352d6477e31b4b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.207"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "75451c9863797ccb725aa45dcbf319937f8d977aa1340aa4503b5729d1248e38"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
