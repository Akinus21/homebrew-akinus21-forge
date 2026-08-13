class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.192/corten-v0.0.192"
  version "0.0.192"
  sha256 "9ba169b58bf48e74f78fc26ce3370a16506177ba934544050ce150896a6eee5c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.192"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1dcfada43c11d257b628f7b998c4a1f43c3d12851ee69528c615a4dc4efe5404"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
