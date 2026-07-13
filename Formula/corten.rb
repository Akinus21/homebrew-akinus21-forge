class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.107/corten-v0.0.107"
  version "0.0.107"
  sha256 "fff10e53ce9355e56d0b0f31cbe6f20fa3bccdc217e3565e8c21fdc8e44354dc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.107"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "090590c977c585a21c89e12c8b030efff2840e0405a405cef973bde6dc47118a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
