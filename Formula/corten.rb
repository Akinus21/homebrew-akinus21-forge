class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.187/corten-v0.0.187"
  version "0.0.187"
  sha256 "85ded886c04e6f69edc18aebebd48cec8d3d39666bf499cb92be90637180edc7"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.187"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "915d5340a1bacde8fef0800f01c84e6d65f80553d55fb9ad93d0e29f0a0096f1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
