class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.108/corten-v0.0.108"
  version "0.0.108"
  sha256 "7454183a4e07f993115916ae5b78efc29a632033d3db03d48da401e36577722b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.108"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f62882f53289e29c2b5271e059d81aa6fbe12657c7f7d95059fe2e118ce98d46"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
