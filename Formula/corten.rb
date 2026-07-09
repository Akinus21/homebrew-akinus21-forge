class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.61/corten-v0.0.61"
  version "0.0.61"
  sha256 "2e6ba6cf03c6febdc430417690d38c32bc468a05df0f1eef9e91ac9da9462c99"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.61"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3e6edf38ed76596a1073d1de67a3e7ab8fb9f7b53bb83a46255c2751aa604bef"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
