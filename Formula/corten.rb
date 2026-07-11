class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.81/corten-v0.0.81"
  version "0.0.81"
  sha256 "3aff30913b448601d024982bc4e4a137184d5573411e26f5ba4b1768bfc188d1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.81"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d61775f71cb75ede93250273bae6e9aea3e3a3b4353edd9c8460cf5f61369f69"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
