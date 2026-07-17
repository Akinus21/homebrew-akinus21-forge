class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.136/corten-v0.0.136"
  version "0.0.136"
  sha256 "e9c59af0ec2b8446042eea0b2b1d314338119f23fb903d9b025141da04eeca51"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.136"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "81f602e74ee6ff2e33dc11be8e157f5cd691d4b52a77dc76150e7dda4a6421dd"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
