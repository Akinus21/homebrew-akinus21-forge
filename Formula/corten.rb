class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.165/corten-v0.0.165"
  version "0.0.165"
  sha256 "def61240e1ce17131e00bbca49fff23c18b34b3183e384338aa88a3d1922c50c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.165"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d99566bd4ba790f6b18c4d1bd2c63290aede4cfd45ab1153c064b3f94d236e48"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
