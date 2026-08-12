class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.170/corten-v0.0.170"
  version "0.0.170"
  sha256 "286b593ca64602a8ff2dc10a7ac3c0d98488b9749c0e1ec0f32f44a45d8454ec"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.170"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a6020447c5bfb5cf45c3b72c2966d298324cd73e642b65f61898a08b2dc3faca"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
