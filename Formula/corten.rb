class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.201/corten-v0.0.201"
  version "0.0.201"
  sha256 "4134ac01467d45ce977891bf09d29c299d664f8f244cdd2388c275856a84299a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.201"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "649f0aea788977b32b68482079564f5c950f480dfa82d248614bf9fd1319d300"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
