class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.59/corten-v0.0.59"
  version "0.0.59"
  sha256 "b1cd5c2dc178e60873cdd14f73ed075e0b19eac096eaac864d8c2b417d8613ee"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.59"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "84548b76fc93bc7e4adfd918c39b7377e2b2d3f256f93dc06b1b287406008737"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
