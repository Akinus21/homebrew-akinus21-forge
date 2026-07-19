class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.142/corten-v0.0.142"
  version "0.0.142"
  sha256 "3fb95c7373909e843eae796d3cb847352840d1adec909840022c1ddee643d3dc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.142"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "98c481ed59b590827bef609b635c055f49506579565f2c8c515902e1209ad47b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
