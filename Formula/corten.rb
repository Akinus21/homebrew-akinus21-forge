class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.96/corten-v0.0.96"
  version "0.0.96"
  sha256 "64653d9a5857fcae388eac5930aa0ae6e55821a18e80eda02f37d5beb69a23ac"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.96"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d218833eaa892a5f6ddd3e093229870aec0d3b9f89cc074be8c9b5b88774b0cf"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
