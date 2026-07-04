class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.52/corten"
  version "0.0.52"
  sha256 "c5cb19dbcc7967327b4f369f3f92d55f7d6cf9207c4d70704f7071b489f87c62"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.52"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c5cb19dbcc7967327b4f369f3f92d55f7d6cf9207c4d70704f7071b489f87c62"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
