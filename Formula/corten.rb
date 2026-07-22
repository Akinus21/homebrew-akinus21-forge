class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.153/corten-v0.0.153"
  version "0.0.153"
  sha256 "5ef5f616185e2c2489c7b481e686ca8362b8c512db89d9d55f38e64c855b08f7"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.153"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "33a4229f078d9222c99840dd8f79911c3083b2dc159d3fc62e59bbfee255eadd"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
