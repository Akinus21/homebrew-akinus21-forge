class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.86/corten-v0.0.86"
  version "0.0.86"
  sha256 "220f4bb7e9c600d1bbfcfc050d9e4937c81fb7048e9a48f346bb1c93b840fd9e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.86"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5f9e720aaf01a6144189099e2bb7fdc34a8c1c092ff16bf3c1abeb1fa38f57bf"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
