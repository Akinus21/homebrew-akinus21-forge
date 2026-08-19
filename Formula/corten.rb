class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.231/corten-v0.0.231"
  version "0.0.231"
  sha256 "e8580b3784ed6bc25c5e58c0805cf886fb04de61c5f0bd7d95ed2742b35330fb"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.231"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "be2bfc8e6506852a3f6294d5b9e6ad402aa81bbcb7dc35e6ca0365e6240521ce"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
