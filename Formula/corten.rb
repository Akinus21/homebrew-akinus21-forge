class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.195/corten-v0.0.195"
  version "0.0.195"
  sha256 "d8bbf93929905da83d25223631c55af72ec179e1fe1bbcb8f228457d5d1384b6"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.195"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "92bb187169cc43429c8fa12490933d14f8b9fbdd0df7d247477aa8bafea64f69"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
