class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.167/corten-v0.0.167"
  version "0.0.167"
  sha256 "1dcee4ea4fb4bcbc316f6185263c3a04ccab72543aab0c217f0edb7b350888ce"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.167"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8af924219c731d73eabc25071ea3831c651c2dbf588795b756376a477dd6f5c7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
