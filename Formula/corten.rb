class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.233/corten-v0.0.233"
  version "0.0.233"
  sha256 "ec0708f30c98717d755e58d6f208bf7ae9708246f545273dab023c09b0f6a34c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.233"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e7cd706ed8dead13e62c1e7ebfd4cb1e5b898c20e083b24f505bfbb3729b5031"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
