class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.212/corten-v0.0.212"
  version "0.0.212"
  sha256 "b8225e14a8f77c94a9e982039b702d6f4e1da05e342fe17f2e5007194b18a600"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.212"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f1bfc97b5c3ed36b56c28a0cd1c32eccc3142b2eb6b7a09401fdfb63bc7a8d6a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
