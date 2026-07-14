class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.116/corten-v0.0.116"
  version "0.0.116"
  sha256 "b35a1b00a63d676db69ef30537ebde5636c7b15a186dc15ea130ab47e38576b3"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.116"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bad9416d58a4649bb798a29c4c7c9fed8b555eaae13ca81e675f5a1fcd664ff8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
