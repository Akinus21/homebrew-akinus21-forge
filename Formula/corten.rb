class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.83/corten-v0.0.83"
  version "0.0.83"
  sha256 "0bf373f1cfd3eee91a6e330bb92a26e5b52b4da4b24e52f406dae0e1121e3b52"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.83"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "22116933f086901d0ebf5ad59c18e1b835480c8e8b09165146fe1c85a7154fa8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
