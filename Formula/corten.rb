class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.177/corten-v0.0.177"
  version "0.0.177"
  sha256 "484148f8ba5b5e089a593e77b03ed62fc4f3a0167d9f984c7fc6cd9beb43116d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.177"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "45f2372478c0dc6297b6e66e6bfedaafd6683cc3164a7bcb5c4e1774ca188e22"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
