class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.117/corten-v0.0.117"
  version "0.0.117"
  sha256 "9d1d7a1164313561e06c8e8320fe07462f882c473b424b563128f31ad4440744"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.117"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ef85cdd9bd793f671d6f8d8e30b424a7d12d79d200be36db9b6ab545f27facec"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
