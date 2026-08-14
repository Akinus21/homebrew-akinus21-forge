class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.219/corten-v0.0.219"
  version "0.0.219"
  sha256 "235735be70f349d1c60ed20106ab9e0019f99c03290c59632d6f372fed7f9444"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.219"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cf0826a14f4b878e3111244c6078490bd0aa93f205aea5f9774de2bfa84c6d18"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
