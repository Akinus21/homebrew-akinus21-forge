class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.60/corten-v0.0.60"
  version "0.0.60"
  sha256 "85942118300296ed507a64f50332db75e2c5cf2639162aaf056f13f5c77a339c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.60"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "442b264a7aac42791a1ba7ad173ee19f9cd5093e358abd7dc309c485c6c6d68e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
