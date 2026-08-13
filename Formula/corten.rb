class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.173/corten-v0.0.173"
  version "0.0.173"
  sha256 "b4cf1a9b74b62ed9b9a365eddea66b81a251b42ffd147d0f1e2a8fecfd3371b2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.173"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a05e7b5c73d8bfefbc04c3676707e6e8df92b9dd8300cb656d88dd13c77211c4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
