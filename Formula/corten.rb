class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.126/corten-v0.0.126"
  version "0.0.126"
  sha256 "9504231dfb29a1010c851ebb2bb2af655434d8335aaddb3d0c283123bc7ae136"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.126"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4af98f3dbe18333dfae977369491505d6878bdc6f93252ed03f2bb672a71a77b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
