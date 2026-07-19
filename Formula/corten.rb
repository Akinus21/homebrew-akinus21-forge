class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.145/corten-v0.0.145"
  version "0.0.145"
  sha256 "28c7ed199723dd3830dab407fe8cb793296564a7409a22837980a7e872464243"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.145"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2df8bb592b1daaaa6701383362789fc76098f47b6c5acd05e1637cdaa3d1a48d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
