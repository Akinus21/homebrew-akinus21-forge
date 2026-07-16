class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.130/corten-v0.0.130"
  version "0.0.130"
  sha256 "85c17eb280b07fbc0ecc2e326b3b1efcc6c24ad2804345ba2fc9a2ef8e347217"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.130"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "afc1db8301d05a588a15197b3d27d90f97e5fe5da7c90797b5f4d71ae2dac931"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
