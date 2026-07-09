class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.64/corten-v0.0.64"
  version "0.0.64"
  sha256 "d09c1de42006afd848e63553f3dc38a7b29a405c2e2d49ff85ef82ab201855ca"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.64"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4adb90b1b7dace5ab7879b4309531c94e1904fda0f05b2813849f3698a593380"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
