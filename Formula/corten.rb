class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.57/corten-v0.0.57"
  version "0.0.57"
  sha256 "8aef35955116a8d7d30508872b571479fbb2b318ca9a21d10198a1f35b7472fb"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.57"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f4699a1fbe93656ed229ce72c0884387c2d7c1293c6f0f32c01abd18963de38d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
