class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.67/corten-v0.0.67"
  version "0.0.67"
  sha256 "ad650560efab67a8d860acefc21b931a737e8e6876fa302f808aa14ae4624813"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.67"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ea299afdf5a03743061b6cb1e820a09e022860d5b5280b3bf3fd7674f91dcedd"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
