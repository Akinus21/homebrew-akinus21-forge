class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.229/corten-v0.0.229"
  version "0.0.229"
  sha256 "362b1c41f29a3d2c63d82ba8e983f08f82643e37c383bdbc14852bdfb4611c0c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.229"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "48d1b70b223d464550a27629843eb2b1cdc82e0d615a38e331111bd955490539"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
