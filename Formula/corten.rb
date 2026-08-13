class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.191/corten-v0.0.191"
  version "0.0.191"
  sha256 "73684a433215dbafef73fd1a152366cb5645ae64ad49fc03e237f35402d93e01"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.191"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "139458e3aa8c63f294215d2160fb8a0a06d5a30dd84bd64712dc4632df858688"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
