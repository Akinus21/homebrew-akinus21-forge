class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.211/corten-v0.0.211"
  version "0.0.211"
  sha256 "c33cb9868d3d903ec2a6131a25d830f5ee60d9b433fc6321455a6304eefc7f54"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.211"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e1d46ed8c1f4ebd7673f18d6952faf9188bcb9398785adf8ff28aeb770253ca7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
