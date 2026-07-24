class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.156/corten-v0.0.156"
  version "0.0.156"
  sha256 "2a88cabc606c170fd70f5cf7b39a86fb66cce44765bd3c69b808a27273266c66"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.156"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "40a2258702209bfb2dcea0a128f0df954121bcd4dd17d3b81b6528c5c09c273e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
