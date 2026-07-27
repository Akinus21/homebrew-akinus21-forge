class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.159/corten-v0.0.159"
  version "0.0.159"
  sha256 "c528a5c925dfae47fd422e66f6d120c97d4aa00e6afecad883903909682fd0d8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.159"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c681baa8a9fbfc582e79fb22a2b17fbc16ad3541bb2c1060dfe93fc619f917ea"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
