class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.197/corten-v0.0.197"
  version "0.0.197"
  sha256 "531d4a1c3e7d1aca6ff6eb6e3088d168591d04dd2b11374403e0eb28dc26d602"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.197"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5e4613415bf5b3a9aa448803d72855c3607b2ac47ad35662bbd2c5b10896bb0d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
