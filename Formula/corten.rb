class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.132/corten-v0.0.132"
  version "0.0.132"
  sha256 "2f46caabdb23f2b382ea37db7fc88a2f5f779b6544fc968c026230e8b4bb52a3"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.132"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e40ca2d9b8a5e3d5246bb8148ae69efca55f8eafc7a1fc0864fce1add7fb551f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
