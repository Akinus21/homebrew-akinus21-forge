class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.95/corten-v0.0.95"
  version "0.0.95"
  sha256 "2ec1f48bfcc6417d92fa0c849ad3c56aa63a838b1cb33f9e262b8583a334c1b3"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.95"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a5a5a53a4ff4f8a80516e455195687ca4452fd3c4f6750850b914a3227353d53"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
