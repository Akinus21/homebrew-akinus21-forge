class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.85/corten-v0.0.85"
  version "0.0.85"
  sha256 "0dba79bd7198a0d07614398ad335f0a7c1951ea7829d7cbb411618c1a8d32299"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.85"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f38ff7f6d57ea62e36304f0316848693b326c85e0dc6d5e5003af06ed49943dc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
