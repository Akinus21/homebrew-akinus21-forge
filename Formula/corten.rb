class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.121/corten-v0.0.121"
  version "0.0.121"
  sha256 "ee6640f6fbe748317c2862007585747989353407832d97e5ff29155fa0c3ab70"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.121"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ff900a95925fef68354490cd761114f19b3d742cd40023f702404e570c516462"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
