class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.79/corten-v0.0.79"
  version "0.0.79"
  sha256 "5e854869f66b64fe25fb767ba0fdf6dbc536d8111c162886286ca9916cfde0a5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.79"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3d44cd7c6edd92dcb3ad062b96ec1813156652f9440888a20104f645f3c26886"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
