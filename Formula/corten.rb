class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.216/corten-v0.0.216"
  version "0.0.216"
  sha256 "5067a0519dafddcbc5b32383cde9f9f16a9779be0b24e80e2992da70223bb2b9"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.216"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c239d6fa987496bdd33ef7e16c239444d221ab00f5f61b397cea87a65f11e7e3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
