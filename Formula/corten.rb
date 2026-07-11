class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.80/corten-v0.0.80"
  version "0.0.80"
  sha256 "26879d4cb4f9f77f9eed398ad306bef5c2e7530bd6660b8aacd35f630b9c5c73"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.80"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dacc56dcb2f562c2276b798297400d387d20f3d27c0cb65b8c5bada092a66c7d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
