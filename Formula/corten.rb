class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.217/corten-v0.0.217"
  version "0.0.217"
  sha256 "3e758d8ddc853e098202068cf0d38ca0095764fe3337baddde296a652a5e5a9f"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.217"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "97e9c4bf8678a1f50b548e76031ad7248d0e6f99bbb7de34de78d4f35bcaea64"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
