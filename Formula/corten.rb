class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.144/corten-v0.0.144"
  version "0.0.144"
  sha256 "c67f681bb8f5315b34b7c98d7a6ae3952dc54b5466355836847d1c39aabfbdf3"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.144"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6998d8982b9a65f3b0298b68600101bcc839efe761c6de673860d4bca64d5972"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
