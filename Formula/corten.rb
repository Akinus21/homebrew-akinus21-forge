class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.105/corten-v0.0.105"
  version "0.0.105"
  sha256 "ece6b1857e6cc6875f0abddfb87e527c906b5e9b5c85f3a206d744134691aae2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.105"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4a5fa04324af43cb12f33262b2cd2976d360abbcd11fb9d6388d0ec518e5b01c"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
