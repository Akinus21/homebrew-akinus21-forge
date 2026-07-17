class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.133/corten-v0.0.133"
  version "0.0.133"
  sha256 "09b6fa2bbb546ef50e78bc5a9bc5045e1bb797ac8d536166efd18207f8aff35a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.133"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8da62933e8b5ca82a8ea3bfbdad91e3e6824c0f1fc6b3d3dd38da2c9d16a8e31"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
