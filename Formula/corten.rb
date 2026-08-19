class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.230/corten-v0.0.230"
  version "0.0.230"
  sha256 "f58b655e81dd785416db5f19df55db509898edcbb45abf0e94e7c8434fffbf61"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.230"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cf0bb6528b212b862de3490160992e445a2002b3c9d7ac356f8399bb7251dfc3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
