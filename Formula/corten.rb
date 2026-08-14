class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.218/corten-v0.0.218"
  version "0.0.218"
  sha256 "73f04e3764df40822f2aaa206ed0958e22a2636e01128cf56e9dfd35aeef9ab4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.218"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "def19cb6d5dab0ec04321a3ce37ade693ed30b57bd48e9efb86ed8a56523c5ca"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
