class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.226/corten-v0.0.226"
  version "0.0.226"
  sha256 "2e7a29a84c3292522895d6bef6df07d546f97334d012d5dfe841341274ccf1b6"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.226"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a2b5bbf8b6b418d83631a29d3efbb7adf84bd3b67883dd7e001a74b0aaa8d1b0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
