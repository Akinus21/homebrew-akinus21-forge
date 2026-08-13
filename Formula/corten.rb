class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.182/corten-v0.0.182"
  version "0.0.182"
  sha256 "9b7fae7aafe2b7abad89be14a797806d4825edbd634dbaca7f139041353a70a4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.182"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "548fecd6f037f9d3ac5135551ff7b62bae5e0b22d52b49b4c45c7664dc9c990d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
