class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.101/corten-v0.0.101"
  version "0.0.101"
  sha256 "4a97b2d3cd249e5987c92dab953046ab8842b6ba90234cb5552335c6bb7adf8a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.101"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "80c3a564b3a878844c47bc3a186569bcba01af87d523e9ebcd546620108c54e9"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
