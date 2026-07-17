class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.134/corten-v0.0.134"
  version "0.0.134"
  sha256 "f49c7320b98c12d64b69eb3a44f633823c625b624266994da6b27545e17532cc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.134"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0ae1f676cb7cbb705a7e713ac577d078ff395e139177b218a3973b2415c74e0c"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
