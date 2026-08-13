class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.172/corten-v0.0.172"
  version "0.0.172"
  sha256 "06c71f720f53ca333f012418a6ab3ca935e4a9c66cf7688d406730f3ebe504ed"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.172"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d15bf42047dfb696c71e373be5caf8dc1bd03955538b5b89c8974e54771b8cf3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
