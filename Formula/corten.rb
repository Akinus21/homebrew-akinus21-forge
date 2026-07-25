class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.158/corten-v0.0.158"
  version "0.0.158"
  sha256 "317da58ac41620897fcc6e3a405e64ae5bf7d844f8ab04e0910b0600c242ed59"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.158"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3b261ade97494a6b1b22fbb0e3a374ae87925096822fb1e6467204c315c3c6e8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
