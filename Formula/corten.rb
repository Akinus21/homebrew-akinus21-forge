class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.77/corten-v0.0.77"
  version "0.0.77"
  sha256 "77a294f8825f7410a309a54b9cbbcc296db11ea3683ac5b2c66650a57bc9027e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.77"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d8ffc52a167ef1441c9ac88cc0b02c97839fd66451c0e866dc35b3c93659f818"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
