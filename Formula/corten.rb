class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.227/corten-v0.0.227"
  version "0.0.227"
  sha256 "f57536ad393fb390fffbef5b2798f9275d5d72e7f72252b36835c53d79a391c0"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.227"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "39b51db8696674862e899842f422ef36a02d768b3c60506793fc65e4e17ab2cb"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
