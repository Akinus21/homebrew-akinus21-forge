class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.205/corten-v0.0.205"
  version "0.0.205"
  sha256 "cfe8784b79691fb90a4087a004004ef75302b860c5edea149704455895569a67"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.205"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e19fe75dcdbb7494dc9332773281c7761869e951fe0b954a4fc94f0d85333c95"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
