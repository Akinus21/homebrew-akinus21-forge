class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.68/corten-v0.0.68"
  version "0.0.68"
  sha256 "92ebed094a0d2a77441faafcc48666a8e52251d63c5f3b0d15f97f64d6d466a4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.68"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c6b7ae62ccdd9845746b055c1dba2eaf561ec75c1756d4d7bee2436f3153049e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
