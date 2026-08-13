class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.199/corten-v0.0.199"
  version "0.0.199"
  sha256 "dc23d1eaa5a6bbe4b601508b00b40a3cb3a73bfdb7a0b2435b8d5a0c386cf2aa"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.199"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1303b1a072f1a9d2bf0c1f71adb9832fc0882c295a782bc6c768c67bb6446c9d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
