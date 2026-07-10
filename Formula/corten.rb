class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.72/corten-v0.0.72"
  version "0.0.72"
  sha256 "9bb9867677998ed346de7203ec376d53340e7ff7462f9296f1b231d1586b9862"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.72"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "26b208a1c649aef3645210575be1625e2337f2423657b62741a7a35aff41dc09"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
