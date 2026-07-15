class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.123/corten-v0.0.123"
  version "0.0.123"
  sha256 "19e9281cc8746af39e9bf17185d208f92c648a124ccb5e0821bb608d8f83ce67"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.123"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "de5dae197ec2e150e5aa57e409473f67b27da76a032221708833f2ec5e06f708"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
