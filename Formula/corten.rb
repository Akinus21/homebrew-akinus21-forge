class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.166/corten-v0.0.166"
  version "0.0.166"
  sha256 "21e8e0173a040639ab061bc3dcf0c104c6b089f54d45a38fad198958f622aa37"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.166"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "caf5b231a64eccf4571fd0aa369025cd705108e0429ce0cb22f86c6b3484d5bd"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
