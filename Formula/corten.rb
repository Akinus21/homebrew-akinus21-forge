class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.118/corten-v0.0.118"
  version "0.0.118"
  sha256 "6dfe7189ff2747e1a56860738f64768ba87deb014c6e6e880a5996142ac6a4f8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.118"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2ead331ed6232bf51300f9c2f9476f25aaba56d748aac6f91fec8abfba102a67"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
