class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.180/corten-v0.0.180"
  version "0.0.180"
  sha256 "3f16a6190299ee6eb3c427ae50dde1f2c726222b1598abd10e602a1dbfaf4e85"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.180"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1d13e97c89dbacf750ed209d4690c336f7854cfa63f3dca45591eee4a9a6b281"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
