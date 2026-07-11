class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.76/corten-v0.0.76"
  version "0.0.76"
  sha256 "64ac65ffdfd7f29d835d3456972770d14d587adba8e2c2c95cf29642da92cf0c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.76"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8e2df4620a00a2055649195a323f6647e0057c8c889bc8904b3256a876348c16"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
