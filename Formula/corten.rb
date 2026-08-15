class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.221/corten-v0.0.221"
  version "0.0.221"
  sha256 "d8ea5dcdc516e83fb51278edf879fa5f5ecc56a18a9bde75f3aa98f4a3e31ac8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.221"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a7b718d709e09d75401c058aaebb6bae9bf2452d4f4fdf8c59b61382a4a0f965"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
