class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.122/corten-v0.0.122"
  version "0.0.122"
  sha256 "d5244b412bf4295cefba8025a8ae0b39ec805e7cdbb8fd3a518a5799e26c066c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.122"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ee5929532fc57d21e21e2c4a2bfc62a40001ff4c8016fa7f0a96d921b3c90c61"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
