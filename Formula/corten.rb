class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.154/corten-v0.0.154"
  version "0.0.154"
  sha256 "fb7c66f5adb06fe0b58cc6df2fb34a16f4bb73e66009fdae5431ec1111d2cdab"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.154"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6c6efff0555a70d2f21f25e3d69b3985211b1a08b1b90f012a9600724e6398a8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
