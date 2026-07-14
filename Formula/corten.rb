class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.119/corten-v0.0.119"
  version "0.0.119"
  sha256 "5f0d21f7cda1c7a15db158f47998cd074327eb61de736d6ab3bd9815b814e9c1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.119"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f1908af0b7e7b7d66317b7d5caf414fdf1444556a65bc315e2fb74f3a310774a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
