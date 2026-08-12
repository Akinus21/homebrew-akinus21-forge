class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.168/corten-v0.0.168"
  version "0.0.168"
  sha256 "aa28ae67dd87fc73c81574a2e2ac3f2085c1200e5e781a72bf147d2f6f654894"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.168"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d2d06266501f2476e9a66764060a7ae9c8fb76e9ff20d5b0f0a00c46c353c14b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
