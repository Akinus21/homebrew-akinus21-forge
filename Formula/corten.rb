class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.202/corten-v0.0.202"
  version "0.0.202"
  sha256 "1874676a2a827b525f83ddad08b401233fa06ffbb09b51b868e72be39de4b922"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.202"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "494ec9758341fde24fc6da11c846055666338b2587a61f71f1633ca059af6e45"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
