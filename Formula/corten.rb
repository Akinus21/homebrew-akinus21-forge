class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.160/corten-v0.0.160"
  version "0.0.160"
  sha256 "f261d8abaf0c763b636065d12d620fceb9a19e4a25c5dc42a2b880a5de7f6555"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.160"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "10b1e7c11960e76b9dd954417679aedfff5b34234c21be45ebb91631de2e3f1a"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
