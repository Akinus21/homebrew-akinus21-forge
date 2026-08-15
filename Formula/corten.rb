class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.225/corten-v0.0.225"
  version "0.0.225"
  sha256 "9c9574a633df792c87f1de4dab5755e27902fcb26843f6c1eb2f2d82551fd961"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.225"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "84bcb33216579d6e259dcc425f1fb2ee320c51c821db581e7b49b0cd66da812f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
