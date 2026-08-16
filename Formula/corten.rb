class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.228/corten-v0.0.228"
  version "0.0.228"
  sha256 "93f2f6f8453b2c08386f7267c50c11ba7c57ceed678d4aa0ed9ef010af12a76c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.228"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f6bac04a4415feb5b567d3789bad716c3bc05989b17696ad2e717a72d9b77e52"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
