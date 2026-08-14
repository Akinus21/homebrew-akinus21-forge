class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.203/corten-v0.0.203"
  version "0.0.203"
  sha256 "7d64709e9d72f6b841b6caceb742303a99fc4cfaf110bd008796f35d005ce8df"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.203"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "67a2d0d95ef1dfabb8903ffac557d04e71a24da0ebbd31e6062232476f14271a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
