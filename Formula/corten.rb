class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.139/corten-v0.0.139"
  version "0.0.139"
  sha256 "72b98082a6256a71fb2f6cb246b50ccb6ead8f75b23cb103d59b2f2087ee53ba"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.139"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "71930e0ea157682b7ac01091aa84b9dd500ee9711e877a70b8c9bddc87d283ea"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
