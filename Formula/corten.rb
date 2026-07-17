class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.135/corten-v0.0.135"
  version "0.0.135"
  sha256 "307196ab6b4b0765ae8a8ecda7feb3efecb6656b722bebbe18b8b0edb8ad9df5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.135"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "222653f06376091a63708318870f78b31273fc2e4dd919cda8d64e8b25f826be"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
