class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.98/corten-v0.0.98"
  version "0.0.98"
  sha256 "3f58634dc02c7e461d683bebd6d49a8fd17e499ac7e7c5930f8a21363ea54061"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.98"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5d756a35df7f22eee9a94722985b043c7eb099e30388dadd2a944dd2742cd55b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
